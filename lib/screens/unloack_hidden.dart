import 'package:flutter/material.dart';
import '../models/folder.dart';
import '../services/secure_service.dart';
import 'folder_screen.dart';

class UnlockHiddenScreen extends StatefulWidget {
  final Folder folder;
  const UnlockHiddenScreen({super.key, required this.folder});

  @override
  State<UnlockHiddenScreen> createState() => _UnlockHiddenScreenState();
}

class _UnlockHiddenScreenState extends State<UnlockHiddenScreen> {
  final TextEditingController _pwd = TextEditingController();
  String? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unlock Hidden Folder')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Enter password to unlock', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 24),
            TextField(
              controller: _pwd,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                border: const OutlineInputBorder(),
                errorText: error,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              child: const Text('Unlock'),
              onPressed: () async {
                final hash = widget.folder.passwordHash ?? '';
                if (_pwd.text.hashCode.toString() == hash) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => FolderScreen(folderId: widget.folder.id)),
                  );
                } else {
                  setState(() => error = 'Incorrect password');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}