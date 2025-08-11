import 'package:flutter/material.dart';
import 'package:modern_notes_app/screens/unloack_hidden.dart';
import 'package:provider/provider.dart';
import '../services/data_service.dart';
import 'folder_screen.dart';


class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final data = Provider.of<DataService>(context);
    final results = query.isEmpty
        ? []
        : data.folders.where((f) => !f.isHidden && f.name.toLowerCase().contains(query.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Folders'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Enter folder name',
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => setState(() => query = val),
              onSubmitted: (val) => _checkHiddenFolder(context, data, val),
            ),
            const SizedBox(height: 24),
            if (results.isNotEmpty)
              Expanded(
                child: ListView(
                  children: results.map((f) => ListTile(
                    title: Text(f.name),
                    leading: const Icon(Icons.folder),
                    onTap: () => Navigator.push(context, MaterialPageRoute(
                      builder: (_) => FolderScreen(folderId: f.id),
                    )),
                  )).toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _checkHiddenFolder(BuildContext context, DataService data, String val) async {
    final hidden = data.findHiddenFolderByExactName(val);
    if (hidden != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => UnlockHiddenScreen(folder: hidden)),
      );
    }
  }
}