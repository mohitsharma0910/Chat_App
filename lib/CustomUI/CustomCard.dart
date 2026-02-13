import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:new_chat_application/Model/ChatModel.dart';
import 'package:new_chat_application/Screens/IndividualPage.dart';

class CustomCard extends StatefulWidget {
  const CustomCard({
    super.key,
    required this.chatModel,
    required this.sourchat,
  });

  final ChatModel chatModel;
  final ChatModel sourchat;

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard> {
  File? _imageFile;

  Future<void> _pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
      Navigator.pop(context); // Close dialog after picking
    }
  }

  void _showImageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child:
                    _imageFile != null
                        ? Image.file(
                          _imageFile!,
                          height: 150,
                          width: 150,
                          fit: BoxFit.cover,
                        )
                        : Container(
                          color: Colors.blueGrey,
                          height: 150,
                          width: 150,
                          child: Padding(
                            padding: const EdgeInsets.all(30.0),
                            child: SvgPicture.asset(
                              widget.chatModel.isGroup
                                  ? "assets/groups.svg"
                                  : "assets/person.svg",
                              color: Colors.white,
                            ),
                          ),
                        ),
              ),
              const SizedBox(height: 10),
              // Upload buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.photo_library,
                      size: 26,
                      color: Colors.tealAccent,
                    ),
                    onPressed: () => _pickImage(ImageSource.gallery),
                  ),
                  const SizedBox(width: 30),
                  IconButton(
                    icon: const Icon(
                      Icons.camera_alt,
                      size: 26,
                      color: Colors.tealAccent,
                    ),
                    onPressed: () => _pickImage(ImageSource.camera),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (contex) => IndividualPage(
                  chatModel: widget.chatModel,
                  sourchat: widget.sourchat,
                ),
          ),
        );
      },
      child: Column(
        children: [
          ListTile(
            leading: GestureDetector(
              onTap: () {
                _showImageDialog(context);
              },
              child: CircleAvatar(
                radius: 22,
                backgroundColor: Colors.blueGrey,
                backgroundImage:
                    _imageFile != null ? FileImage(_imageFile!) : null,
                child:
                    _imageFile == null
                        ? SvgPicture.asset(
                          widget.chatModel.isGroup
                              ? "assets/groups.svg"
                              : "assets/person.svg",
                          color: Colors.white,
                          height: 24,
                          width: 24,
                        )
                        : null,
              ),
            ),
            title: Text(
              widget.chatModel.name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            subtitle: Row(
              children: [
                const Icon(Icons.done_all),
                const SizedBox(width: 3),
                Text(
                  widget.chatModel.currentMessage,
                  style: const TextStyle(fontSize: 13),
                ),
              ],
            ),
            trailing: Text(widget.chatModel.time),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 20, left: 80),
            child: Divider(thickness: 1),
          ),
        ],
      ),
    );
  }
}
