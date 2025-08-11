import 'package:flutter/material.dart';
import '../models/note.dart';

class AddNoteDialog extends StatefulWidget {
  const AddNoteDialog({super.key});
  @override
  State<AddNoteDialog> createState() => _AddNoteDialogState();
}

class _AddNoteDialogState extends State<AddNoteDialog> {
  final _title = TextEditingController();
  final _content = TextEditingController();
  bool _isTodo = false;
  DateTime? _reminder;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create Note'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: _content,
              decoration: const InputDecoration(labelText: 'Content'),
              maxLines: 3,
            ),
            Row(
              children: [
                Checkbox(
                  value: _isTodo,
                  onChanged: (val) => setState(() => _isTodo = val ?? false),
                ),
                const Text('To-do'),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.alarm),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(_reminder == null ? 'No reminder' : _reminder.toString()),
                ),
                TextButton(
                  child: const Text('Pick'),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      final time = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (time != null) {
                        setState(() {
                          _reminder = DateTime(picked.year, picked.month, picked.day, time.hour, time.minute);
                        });
                      }
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(child: const Text('Cancel'), onPressed: () => Navigator.pop(context)),
        ElevatedButton(
          child: const Text('Create'),
          onPressed: () {
            if (_title.text.trim().isEmpty) return;
            final note = Note(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              title: _title.text.trim(),
              content: _content.text.trim(),
              isTodo: _isTodo,
              reminder: _reminder,
            );
            Navigator.pop(context, note);
          },
        ),
      ],
    );
  }
}