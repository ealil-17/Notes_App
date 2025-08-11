import 'note.dart';

class Folder {
  String id;
  String name;
  bool isHidden;
  String? passwordHash;
  List<Note> notes;

  Folder({
    required this.id,
    required this.name,
    this.isHidden = false,
    this.passwordHash,
    this.notes = const [],
  });

  factory Folder.fromJson(Map<String, dynamic> json) => Folder(
    id: json['id'],
    name: json['name'],
    isHidden: json['isHidden'] ?? false,
    passwordHash: json['passwordHash'],
    notes: (json['notes'] as List<dynamic>? ?? []).map((e) => Note.fromJson(e)).toList(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'isHidden': isHidden,
    'passwordHash': passwordHash,
    'notes': notes.map((e) => e.toJson()).toList(),
  };
}