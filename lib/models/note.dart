import 'dart:convert';

class Note {
  String id;
  String title;
  String content;
  bool isTodo;
  List<String> todoItems;          // For todo lists
  List<String> filePaths;          // For attachments (files or media)
  bool isMedia;                    // True if filePaths are media (images/videos)
  bool isCompleted;                // For todo note completion
  DateTime? reminder;              // Optional reminder
  List<String> photoPaths;         // (optional legacy, can be merged with filePaths)

  Note({
    required this.id,
    required this.title,
    required this.content,
    this.isTodo = false,
    this.todoItems = const [],
    this.filePaths = const [],
    this.isMedia = false,
    this.isCompleted = false,
    this.reminder,
    this.photoPaths = const [],
  });

  // JSON serialization
  factory Note.fromJson(Map<String, dynamic> json) => Note(
        id: json['id'],
        title: json['title'],
        content: json['content'],
        isTodo: json['isTodo'] ?? false,
        todoItems: (json['todoItems'] as List<dynamic>? ?? []).cast<String>(),
        filePaths: (json['filePaths'] as List<dynamic>? ?? []).cast<String>(),
        isMedia: json['isMedia'] ?? false,
        isCompleted: json['isCompleted'] ?? false,
        reminder: json['reminder'] == null ? null : DateTime.parse(json['reminder']),
        photoPaths: (json['photoPaths'] as List<dynamic>? ?? []).cast<String>(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'content': content,
        'isTodo': isTodo,
        'todoItems': todoItems,
        'filePaths': filePaths,
        'isMedia': isMedia,
        'isCompleted': isCompleted,
        'reminder': reminder?.toIso8601String(),
        'photoPaths': photoPaths,
      };

  // Clone method (optional)
  Note copyWith({
    String? id,
    String? title,
    String? content,
    bool? isTodo,
    List<String>? todoItems,
    List<String>? filePaths,
    bool? isMedia,
    bool? isCompleted,
    DateTime? reminder,
    List<String>? photoPaths,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      isTodo: isTodo ?? this.isTodo,
      todoItems: todoItems ?? this.todoItems,
      filePaths: filePaths ?? this.filePaths,
      isMedia: isMedia ?? this.isMedia,
      isCompleted: isCompleted ?? this.isCompleted,
      reminder: reminder ?? this.reminder,
      photoPaths: photoPaths ?? this.photoPaths,
    );
  }
}