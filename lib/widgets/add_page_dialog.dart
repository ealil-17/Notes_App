import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../models/note.dart';

class AddPageDialog extends StatefulWidget {
  const AddPageDialog({super.key});
  @override
  State<AddPageDialog> createState() => _AddPageDialogState();
}

class _AddPageDialogState extends State<AddPageDialog> {
  PageType? _selectedType;

  // For text note
  final _titleCtrl = TextEditingController();
  final _contentCtrl = TextEditingController();

  // For todo list
  final _todoTitleCtrl = TextEditingController();
  final List<String> _todos = [];
  final _singleTodoCtrl = TextEditingController();

  // For file/media
  String? _fileName;
  String? _filePath;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add a Page'),
      content: _selectedType == null
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _optionTile(Icons.insert_drive_file, "Upload File", PageType.file),
                _optionTile(Icons.photo, "Upload Media", PageType.media),
                _optionTile(Icons.text_snippet_outlined, "New Text Note", PageType.text),
                _optionTile(Icons.checklist, "New Todo List", PageType.todo),
              ],
            )
          : _selectedType == PageType.text
              ? _buildTextNote(context)
              : _selectedType == PageType.todo
                  ? _buildTodoList(context)
                  : _buildFileMedia(context),
      actions: [
        if (_selectedType != null)
          TextButton(
            child: const Text('Back'),
            onPressed: () => setState(() => _selectedType = null),
          ),
        TextButton(
          child: const Text('Cancel'),
          onPressed: () => Navigator.pop(context),
        ),
        if (_selectedType == PageType.text ||
            _selectedType == PageType.todo ||
            ((_selectedType == PageType.file || _selectedType == PageType.media) && _filePath != null))
          ElevatedButton(
            child: const Text('Create'),
            onPressed: () {
              Note? note;
              if (_selectedType == PageType.text) {
                if (_titleCtrl.text.trim().isEmpty) return;
                note = Note(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: _titleCtrl.text.trim(),
                  content: _contentCtrl.text.trim(),
                );
              } else if (_selectedType == PageType.todo) {
                if (_todoTitleCtrl.text.trim().isEmpty || _todos.isEmpty) return;
                note = Note(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: _todoTitleCtrl.text.trim(),
                  content: "",
                  isTodo: true,
                  todoItems: _todos,
                );
              } else if (_selectedType == PageType.file || _selectedType == PageType.media) {
                if (_filePath == null) return;
                note = Note(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: _fileName ?? "Attachment",
                  content: "",
                  filePaths: [_filePath!],
                  isMedia: _selectedType == PageType.media,
                );
              }
              Navigator.pop(context, note);
            },
          ),
      ],
    );
  }

  Widget _optionTile(IconData icon, String label, PageType type) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () => setState(() => _selectedType = type),
    );
  }

  Widget _buildTextNote(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titleCtrl,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _contentCtrl,
            decoration: const InputDecoration(labelText: 'Content'),
            minLines: 3,
            maxLines: 5,
          ),
        ],
      );

  Widget _buildTodoList(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _todoTitleCtrl,
            decoration: const InputDecoration(labelText: 'Todo List Title'),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _singleTodoCtrl,
                  decoration: const InputDecoration(labelText: 'Add Todo Item'),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  if (_singleTodoCtrl.text.trim().isNotEmpty) {
                    setState(() {
                      _todos.add(_singleTodoCtrl.text.trim());
                      _singleTodoCtrl.clear();
                    });
                  }
                },
              )
            ],
          ),
          const SizedBox(height: 8),
          ..._todos.map((t) => ListTile(
                title: Text(t),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => setState(() => _todos.remove(t)),
                ),
              )),
        ],
      );

  Widget _buildFileMedia(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_fileName != null)
            ListTile(
              leading: const Icon(Icons.insert_drive_file),
              title: Text(_fileName!),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => setState(() {
                  _fileName = null;
                  _filePath = null;
                }),
              ),
            ),
          if (_filePath == null)
            ElevatedButton.icon(
              icon: Icon(_selectedType == PageType.file ? Icons.upload_file : Icons.photo_library),
              label: Text(_selectedType == PageType.file ? 'Choose File' : 'Pick Media'),
              onPressed: () async {
                String? path;
                String? name;
                if (_selectedType == PageType.file) {
                  FilePickerResult? result = await FilePicker.platform.pickFiles();
                  if (result != null && result.files.single.path != null) {
                    path = result.files.single.path!;
                    name = result.files.single.name;
                  }
                } else if (_selectedType == PageType.media) {
                  final picker = ImagePicker();
                  final picked = await picker.pickImage(source: ImageSource.gallery);
                  if (picked != null) {
                    path = picked.path;
                    name = picked.name;
                  }
                }
                if (path != null) {
                  // Copy to app directory for safe storage
                  final appDir = await getApplicationDocumentsDirectory();
                  final newFile = await File(path).copy('${appDir.path}/$name');
                  setState(() {
                    _filePath = newFile.path;
                    _fileName = name;
                  });
                }
              },
            ),
        ],
      );
}

enum PageType { file, media, text, todo }