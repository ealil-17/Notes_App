import 'package:flutter/material.dart';
import '../models/folder.dart';

class AddFolderDialog extends StatefulWidget {
  const AddFolderDialog({super.key});
  @override
  State<AddFolderDialog> createState() => _AddFolderDialogState();
}

class _AddFolderDialogState extends State<AddFolderDialog> {
  final _name = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create Folder'),
      content: TextField(
        controller: _name,
        decoration: const InputDecoration(labelText: 'Folder name'),
      ),
      actions: [
        TextButton(child: const Text('Cancel'), onPressed: () => Navigator.pop(context)),
        ElevatedButton(
          child: const Text('Create'),
          onPressed: () {
            if (_name.text.trim().isEmpty) return;
            final folder = Folder(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              name: _name.text.trim(),
              isHidden: false,
              passwordHash: null,
            );
            Navigator.pop(context, folder);
          },
        ),
      ],
    );
  }
}