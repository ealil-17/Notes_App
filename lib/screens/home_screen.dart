import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/data_service.dart';
import '../models/folder.dart';
import 'folder_screen.dart';
import '../widgets/add_folder_dialog.dart';
import 'search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = Provider.of<DataService>(context);
    final folders = data.folders.where((f) => !f.isHidden).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Modern Notes', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen())),
          )
        ],
      ),
      body: folders.isEmpty
          ? const Center(child: Text('No folders yet. Tap + to add.'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: folders.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (ctx, i) => ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                tileColor: Theme.of(context).colorScheme.surfaceVariant,
                leading: const Icon(Icons.folder_rounded, size: 40),
                title: Text(folders[i].name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => FolderScreen(folderId: folders[i].id),
                )),
                onLongPress: () => _showFolderOptionsDialog(context, folders[i], data),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final folder = await showDialog<Folder>(context: context, builder: (_) => const AddFolderDialog());
          if (folder != null) data.addFolder(folder);
        },
        child: const Icon(Icons.create_new_folder_rounded),
      ),
    );
  }

  void _showFolderOptionsDialog(BuildContext ctx, Folder folder, DataService data) {
    showDialog(
      context: ctx,
      builder: (_) => AlertDialog(
        title: Text(folder.name),
        actions: [
          if (!folder.isHidden)
            TextButton(
              child: const Text('Hide', style: TextStyle(color: Colors.orange)),
              onPressed: () async {
                Navigator.pop(ctx); // Close options dialog
                final password = await showDialog<String>(
                  context: ctx,
                  builder: (_) => const _SetPasswordDialog(),
                );
                if (password != null && password.trim().isNotEmpty) {
                  final updated = Folder(
                    id: folder.id,
                    name: folder.name,
                    isHidden: true,
                    passwordHash: password.hashCode.toString(),
                    notes: folder.notes,
                  );
                  data.updateFolder(updated);
                }
              },
            ),
          if (folder.isHidden)
            TextButton(
              child: const Text('Unhide', style: TextStyle(color: Colors.green)),
              onPressed: () {
                final unhidden = Folder(
                  id: folder.id,
                  name: folder.name,
                  isHidden: false,
                  passwordHash: null,
                  notes: folder.notes,
                );
                data.updateFolder(unhidden);
                Navigator.pop(ctx);
              },
            ),
          TextButton(
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
            onPressed: () {
              data.deleteFolder(folder.id);
              Navigator.pop(ctx);
            },
          ),
          TextButton(
            child: const Text('Cancel'),
            onPressed: () => Navigator.pop(ctx),
          ),
        ],
      ),
    );
  }
}

class _SetPasswordDialog extends StatefulWidget {
  const _SetPasswordDialog();

  @override
  State<_SetPasswordDialog> createState() => _SetPasswordDialogState();
}

class _SetPasswordDialogState extends State<_SetPasswordDialog> {
  final TextEditingController _pwd = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Set Password to Hide Folder'),
      content: TextField(
        controller: _pwd,
        decoration: const InputDecoration(labelText: 'Password'),
        obscureText: true,
      ),
      actions: [
        TextButton(child: const Text('Cancel'), onPressed: () => Navigator.pop(context)),
        ElevatedButton(
          child: const Text('Hide'),
          onPressed: () {
            if (_pwd.text.trim().isEmpty) return;
            Navigator.pop(context, _pwd.text.trim());
          },
        ),
      ],
    );
  }
}