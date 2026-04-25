import 'package:cloud_firestore/cloud_firestore.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  NoteModel
//  Plain Dart class that maps to/from a Firestore document.
//  Pattern: toMap() for writing, fromDoc() for reading.
// ─────────────────────────────────────────────────────────────────────────────

class NoteModel {
  final String? id;          // Firestore auto-generated doc ID
  final String userId;       // owner's uid
  final String title;
  final String body;
  final List<String> tags;
  final int views;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const NoteModel({
    this.id,
    required this.userId,
    required this.title,
    required this.body,
    this.tags = const [],
    this.views = 0,
    this.createdAt,
    this.updatedAt,
  });

  // ── Serialize: NoteModel → Map (for Firestore write) ─────────────────────
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'title': title,
      'body': body,
      'tags': tags,
      'views': views,
      // FieldValue.serverTimestamp() is set on the SERVER, not the client.
      // Use this instead of DateTime.now() so all timestamps are consistent.
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  // ── Deserialize: Firestore doc → NoteModel ────────────────────────────────
  factory NoteModel.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return NoteModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      title: data['title'] ?? '',
      body: data['body'] ?? '',
      tags: List<String>.from(data['tags'] ?? []),
      views: (data['views'] ?? 0) as int,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
    );
  }

  NoteModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? body,
    List<String>? tags,
    int? views,
  }) {
    return NoteModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      body: body ?? this.body,
      tags: tags ?? this.tags,
      views: views ?? this.views,
    );
  }

  @override
  String toString() => 'NoteModel(id: $id, title: $title)';
}
