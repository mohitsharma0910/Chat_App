import 'package:flutter/material.dart';

import '../DB/database.dart';
import '../Model/NotesModel.dart';

class NotePage extends StatefulWidget {
  const NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  final DBHelper dbHelper = DBHelper.getInstance;
  List<Note> notes = [];

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future<void> loadNotes() async {
    final data = await dbHelper.fetchNotes();
    setState(() {
      notes = data.map((e) => Note.fromMap(e)).toList();
    });
  }

  Future<void> addNote() async {
    if (titleController.text.isNotEmpty && descController.text.isNotEmpty) {
      await dbHelper.addNote({
        'title': titleController.text,
        'description': descController.text,
      });
      titleController.clear();
      descController.clear();
      loadNotes();
    }
  }

  Future<void> updateNote(Note note) async {
    titleController.text = note.title;
    descController.text = note.description;

    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text("Update Note"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: "Title"),
                ),
                TextField(
                  controller: descController,
                  decoration: const InputDecoration(labelText: "Description"),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  await dbHelper.updateNote({
                    'id': note.id,
                    'title': titleController.text,
                    'description': descController.text,
                  });
                  titleController.clear();
                  descController.clear();
                  Navigator.pop(context);
                  loadNotes();
                },
                child: const Text("Update"),
              ),
            ],
          ),
    );
  }

  Future<void> deleteNote(int id) async {
    await dbHelper.deleteNote(id);
    loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notes with SQLite")),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          final note = notes[index];
          return ListTile(
            title: Text(note.title),
            subtitle: Text(note.description),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => updateNote(note),
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => deleteNote(note.id!),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder:
                (_) => AlertDialog(
                  title: const Text("Add Note"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: titleController,
                        decoration: const InputDecoration(labelText: "Title"),
                      ),
                      TextField(
                        controller: descController,
                        decoration: const InputDecoration(
                          labelText: "Description",
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        addNote();
                        Navigator.pop(context);
                      },
                      child: const Text("Save"),
                    ),
                  ],
                ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
