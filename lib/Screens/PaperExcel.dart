import 'dart:io';

import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class PaperToExcelPage extends StatefulWidget {
  const PaperToExcelPage({super.key});

  @override
  State<PaperToExcelPage> createState() => _PaperToExcelPageState();
}

class _PaperToExcelPageState extends State<PaperToExcelPage> {
  File? _imageFile;
  List<List<String>> _tableData = [];

  /// 📸 Pick image from camera
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
      _extractText(File(pickedFile.path));
    }
  }

  /// 🔍 Extract text from image using MLKit
  Future<void> _extractText(File image) async {
    final inputImage = InputImage.fromFile(image);
    final textRecognizer = TextRecognizer();
    final recognisedText = await textRecognizer.processImage(inputImage);

    List<List<String>> rows = [];

    for (var block in recognisedText.blocks) {
      for (var line in block.lines) {
        // split each line into "cells" (words separated by spaces/tabs)
        List<String> cells = line.text.split(RegExp(r'\s+'));
        rows.add(cells);
      }
    }

    textRecognizer.close();

    // normalize rows → pad with empty cells so all rows have equal length
    int maxCols =
        rows.isNotEmpty
            ? rows.map((e) => e.length).reduce((a, b) => a > b ? a : b)
            : 0;

    List<List<String>> normalized =
        rows.map((row) {
          List<String> newRow = List.from(row);
          while (newRow.length < maxCols) {
            newRow.add("");
          }
          return newRow;
        }).toList();

    setState(() {
      _tableData = normalized;
    });
  }

  /// 💾 Export extracted table to Excel
  Future<void> _exportToExcel() async {
    if (_tableData.isEmpty) return;

    var excel = Excel.createExcel();
    Sheet sheet = excel['Sheet1'];

    for (int i = 0; i < _tableData.length; i++) {
      sheet.insertRowIterables(
        _tableData[i].map((e) => TextCellValue(e)).toList(),
        i,
      );
    }

    await Permission.storage.request();
    final dir = await getExternalStorageDirectory();
    String filePath = "${dir!.path}/scanned_data.xlsx";

    File(filePath)
      ..createSync(recursive: true)
      ..writeAsBytesSync(excel.encode()!);

    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Excel saved at: $filePath")));
    }
  }

  @override
  Widget build(BuildContext context) {
    // find maximum number of columns among all rows
    int maxColumns = _tableData.fold<int>(
      0,
      (prev, row) => row.length > prev ? row.length : prev,
    );

    // generate column headers dynamically → Col 1, Col 2, Col N
    final columns = List<DataColumn>.generate(
      maxColumns,
      (index) => DataColumn(label: Text("Col ${index + 1}")),
    );

    // generate rows dynamically
    final rows =
        _tableData.map<DataRow>((row) {
          final paddedRow = List<String>.from(row);
          while (paddedRow.length < maxColumns) {
            paddedRow.add("");
          }
          return DataRow(
            cells: paddedRow.map((cell) => DataCell(Text(cell))).toList(),
          );
        }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Paper to Excel"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(icon: const Icon(Icons.save), onPressed: _exportToExcel),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _pickImage,
        child: const Icon(Icons.camera_alt),
      ),
      body: Column(
        children: [
          if (_imageFile != null)
            Image.file(_imageFile!, height: 200, fit: BoxFit.cover),
          const SizedBox(height: 10),
          Expanded(
            child:
                _tableData.isEmpty
                    ? const Center(child: Text("📄 No data extracted yet."))
                    : SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(columns: columns, rows: rows),
                    ),
          ),
        ],
      ),
    );
  }
}
