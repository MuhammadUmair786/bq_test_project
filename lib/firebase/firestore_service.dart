import 'package:cloud_firestore/cloud_firestore.dart';

import 'note_model.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  FirestoreService
//  Demonstrates:
//    • addDoc     → Create
//    • getDoc / getDocs → Read (once)
//    • updateDoc  → Update
//    • deleteDoc  → Delete
//    • onSnapshot (via snapshots() stream) → Real-time listener
//    • Queries    → where / orderBy / limit
// ─────────────────────────────────────────────────────────────────────────────

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Handy helper: reference to the 'notes' collection
  CollectionReference<Map<String, dynamic>> get _notesRef =>
      _db.collection('notes');

  // ── CREATE ────────────────────────────────────────────────────────────────
  // addDoc: Firestore auto-generates the document ID
  Future<DocumentReference> addNote(NoteModel note) async {
    return await _notesRef.add(note.toMap());
  }

  // setDoc: you supply the document ID
  Future<void> setNote(String id, NoteModel note) async {
    await _notesRef.doc(id).set(note.toMap());
  }

  // ── READ (one-time) ───────────────────────────────────────────────────────
  Future<NoteModel?> getNote(String id) async {
    final snap = await _notesRef.doc(id).get();
    if (!snap.exists) return null;
    return NoteModel.fromDoc(snap);
  }

  Future<List<NoteModel>> getAllNotes(String userId) async {
    final snap = await _notesRef
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .get();
    return snap.docs.map(NoteModel.fromDoc).toList();
  }

  // ── UPDATE ────────────────────────────────────────────────────────────────
  // updateDoc: only changes the specified fields (does NOT overwrite the doc)
  Future<void> updateNote(String id,
      {required String title, required String body}) async {
    await _notesRef.doc(id).update({
      'title': title,
      'body': body,
      'updatedAt': FieldValue.serverTimestamp(), // server-side timestamp
    });
  }

  // ── DELETE ────────────────────────────────────────────────────────────────
  Future<void> deleteNote(String id) async {
    await _notesRef.doc(id).delete();
  }

  // ── FIRESTORE STREAM (real-time listener) ────────────────────────────────
  // .snapshots() returns a Stream<QuerySnapshot>.
  // Every time data changes in Firestore, a new snapshot is pushed.
  // Attach this to a StreamBuilder widget — no polling needed.
  Stream<List<NoteModel>> notesStream(String userId) {
    return _notesRef
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots() // ← This is the magic: real-time updates
        .map((snap) => snap.docs.map(NoteModel.fromDoc).toList());
  }

  // ── SINGLE DOC STREAM ─────────────────────────────────────────────────────
  Stream<NoteModel?> noteStream(String id) {
    return _notesRef.doc(id).snapshots().map((snap) {
      if (!snap.exists) return null;
      return NoteModel.fromDoc(snap);
    });
  }

  // ── ADVANCED QUERIES ──────────────────────────────────────────────────────
  Future<List<NoteModel>> searchNotes({
    required String userId,
    String? tag,
    int limit = 10,
  }) async {
    Query<Map<String, dynamic>> query =
        _notesRef.where('userId', isEqualTo: userId);

    if (tag != null) {
      // arrayContains: checks if 'tags' array field contains the value
      query = query.where('tags', arrayContains: tag);
    }

    final snap =
        await query.orderBy('createdAt', descending: true).limit(limit).get();

    return snap.docs.map(NoteModel.fromDoc).toList();
  }

  // ── BATCH WRITE ───────────────────────────────────────────────────────────
  // Atomic: all succeed or all fail together
  Future<void> batchDelete(List<String> ids) async {
    final batch = _db.batch();
    for (final id in ids) {
      batch.delete(_notesRef.doc(id));
    }
    await batch.commit();
  }

  // ── TRANSACTION ───────────────────────────────────────────────────────────
  // Read then write atomically — useful for counters, transfers
  Future<void> incrementViewCount(String noteId) async {
    await _db.runTransaction((txn) async {
      final ref = _notesRef.doc(noteId);
      final snap = await txn.get(ref);
      final current = (snap.data()?['views'] ?? 0) as int;
      txn.update(ref, {'views': current + 1});
    });
  }
}
