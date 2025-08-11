import 'package:flutter/material.dart';
import 'package:modern_notes_app/widgets/add_page_dialog.dart';
import 'package:provider/provider.dart';
import '../services/data_service.dart';
import '../models/note.dart';
import '../models/folder.dart';
import '../widgets/add_note_dialog.dart';
import 'note_screen.dart';

class FolderScreen extends StatelessWidget {
  final String folderId;
  const FolderScreen({super.key, required this.folderId});

  @override
  Widget build(BuildContext context) {
    final folderId = this.folderId;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Expanded(
              child: Consumer<DataService>(
                builder: (context, data, _) {
                  final folder = data.folders.firstWhere((f) => f.id == folderId);
                  return Text(folder.name);
                },
              ),
            ),
            // ...existing code for unhide button...
          ],
        ),
      ),
      body: Consumer<DataService>(
        builder: (context, data, _) {
          final folder = data.folders.firstWhere((f) => f.id == folderId);
          return folder.notes.isEmpty
              ? const Center(child: Text('No notes yet. Tap + to add.'))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: folder.notes.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (ctx, i) => _noteTile(context, folder, folder.notes[i]),
                );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final note = await showDialog<Note>(
            context: context,
            builder: (_) => AddPageDialog(),
          );
          if (note != null) {
            Provider.of<DataService>(context, listen: false).addNote(folderId, note);
          }
        },
        child: const Icon(Icons.note_add_rounded),
      ),
    );
  }

  Widget _noteTile(BuildContext context, Folder folder, Note note) {
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      tileColor: Theme.of(context).colorScheme.primaryContainer,
      leading: Icon(note.isTodo ? Icons.check_box_outline_blank : Icons.sticky_note_2, size: 32),
      title: Text(note.title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: note.reminder != null
          ? Row(
              children: [
                const Icon(Icons.alarm, size: 14),
                const SizedBox(width: 4),
                Text('${note.reminder}'),
              ],
            )
          : null,
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.push(context, MaterialPageRoute(
        builder: (_) => NoteScreen(folderId: folder.id, noteId: note.id),
      )),
    );
  }
}