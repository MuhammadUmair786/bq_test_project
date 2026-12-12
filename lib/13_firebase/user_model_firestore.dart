/// Simple user model for the Firestore `users` collection.
class UserModelFirestore {
  final String uid;
  final String email;
  final String name;

  UserModelFirestore({
    required this.uid,
    required this.email,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return {'uid': uid, 'email': email, 'name': name};
  }

  factory UserModelFirestore.fromMap(Map<String, dynamic> map) {
    return UserModelFirestore(
      uid: map['uid'] as String? ?? '',
      email: map['email'] as String? ?? '',
      name: map['name'] as String? ?? '',
    );
  }
}
