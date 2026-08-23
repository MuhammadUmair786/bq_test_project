/// Simple event model for the Firestore `events` collection.
/// Joined users are stored as a list of user uids inside the event document.
class EventModelFirestore {
  final String id;
  final String title;
  final String description;
  final String createdByUid;
  final String createdByEmail;
  final List<String> joinedUserIds;
  final DateTime createdAt;

  EventModelFirestore({
    required this.id,
    required this.title,
    required this.description,
    required this.createdByUid,
    required this.createdByEmail,
    required this.joinedUserIds,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'createdByUid': createdByUid,
      'createdByEmail': createdByEmail,
      'joinedUserIds': joinedUserIds,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory EventModelFirestore.fromMap(String id, Map<String, dynamic> map) {
    final joined = map['joinedUserIds'];
    return EventModelFirestore(
      id: id,
      title: map['title'] as String? ?? '',
      description: map['description'] as String? ?? '',
      createdByUid: map['createdByUid'] as String? ?? '',
      createdByEmail: map['createdByEmail'] as String? ?? '',
      joinedUserIds: joined is List
          ? joined.map((e) => e.toString()).toList()
          : <String>[],
      createdAt: DateTime.tryParse(map['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
