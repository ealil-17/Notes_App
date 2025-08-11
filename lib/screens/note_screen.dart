import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/data_service.dart';
import '../models/note.dart';
import 'package:image_picker/image_picker.dart';

class NoteScreen extends StatefulWidget {
  final String folderId;
  final String noteId;
  const NoteScreen({super.key, required this.folderId, required this.noteId});

  @override
  State<NoteScreen> createState() => _NoteScreenState();
}

class _NoteScreenState extends State<NoteScreen> {
  late Note note;

  @override
  void initState() {
    super.initState();
    final data = Provider.of<DataService>(context, listen: false);
    final folder = data.folders.firstWhere((f) => f.id == widget.folderId);
    note = folder.notes.firstWhere((n) => n.id == widget.noteId);
  }

  void _addPhoto() async {
    final picker = ImagePicker();
    final img = await picker.pickImage(source: ImageSource.gallery);
    if (img != null) {
      setState(() {
        note.photoPaths.add(img.path);
      });
      Provider.of<DataService>(context, listen: false).updateNote(widget.folderId, note);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(note.title),
        actions: [
          IconButton(
            icon: Icon(note.isTodo && !note.isCompleted ? Icons.check_box : Icons.check_box_outline_blank),
            onPressed: () {
              setState(() {
                note.isCompleted = !note.isCompleted;
              });
              Provider.of<DataService>(context, listen: false).updateNote(widget.folderId, note);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            if (note.photoPaths.isNotEmpty)
              SizedBox(
                height: 110,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: note.photoPaths.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (ctx, i) => Image.file(
                    File(note.photoPaths[i]),
                    width: 100, height: 100, fit: BoxFit.cover,
                  ),
                ),
              ),
            const SizedBox(height: 12),
            Text(note.content, style: const TextStyle(fontSize: 18)),
            if (note.reminder != null)
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Row(
                  children: [
                    const Icon(Icons.alarm),
                    const SizedBox(width: 6),
                    Text('${note.reminder}'),
                  ],
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addPhoto,
        child: const Icon(Icons.add_photo_alternate),
      ),
    );
  }
}