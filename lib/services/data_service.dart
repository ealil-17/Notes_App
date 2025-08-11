import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/folder.dart';
import '../models/note.dart';

class DataService extends ChangeNotifier {
  List<Folder> _folders = [];
  List<Folder> get folders => _folders;

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('folders');
    if (data != null) {
      final decoded = json.decode(data) as List;
      _folders = decoded.map((e) => Folder.fromJson(e)).toList();
      notifyListeners();
    }
  }

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('folders', json.encode(_folders.map((e) => e.toJson()).toList()));
  }

  void addFolder(Folder folder) {
    _folders.add(folder);
    saveData();
    notifyListeners();
  }

  void updateFolder(Folder folder) {
    final idx = _folders.indexWhere((f) => f.id == folder.id);
    if (idx != -1) _folders[idx] = folder;
    saveData();
    notifyListeners();
  }

  void deleteFolder(String folderId) {
    _folders.removeWhere((f) => f.id == folderId);
    saveData();
    notifyListeners();
  }

  void addNote(String folderId, Note note) {
    final folder = _folders.firstWhere((f) => f.id == folderId);
    folder.notes.add(note);
    saveData();
    notifyListeners();
  }

  void updateNote(String folderId, Note note) {
    final folder = _folders.firstWhere((f) => f.id == folderId);
    final idx = folder.notes.indexWhere((n) => n.id == note.id);
    if (idx != -1) folder.notes[idx] = note;
    saveData();
    notifyListeners();
  }

  void deleteNote(String folderId, String noteId) {
    final folder = _folders.firstWhere((f) => f.id == folderId);
    folder.notes.removeWhere((n) => n.id == noteId);
    saveData();
    notifyListeners();
  }

  List<Folder> searchFolders(String query) {
    return _folders.where((f) => f.name.toLowerCase().contains(query.toLowerCase())).toList();
  }

  Folder? findHiddenFolderByExactName(String name) {
    try {
      return _folders.firstWhere((f) => f.isHidden && f.name == name);
    } catch (_) {
      return null;
    }
  }
}