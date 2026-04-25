import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'firebase_badge.dart';
import 'firestore_service.dart';
import 'note_model.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  FirestoreStreamScreen
//  Demonstrates: .snapshots() stream → StreamBuilder
//
//  KEY CONCEPT:
//  Instead of calling getDocs() once, we attach an onSnapshot listener.
//  Every time ANY document in the collection changes (add / update / delete),
//  Firebase pushes a new snapshot to the stream — no polling needed.
//
//  In Flutter, we consume this with a StreamBuilder widget.
// ─────────────────────────────────────────────────────────────────────────────

class FirestoreStreamScreen extends StatefulWidget {
  final String userId;
  const FirestoreStreamScreen({super.key, required this.userId});

  @override
  State<FirestoreStreamScreen> createState() => _FirestoreStreamScreenState();
}

class _FirestoreStreamScreenState extends State<FirestoreStreamScreen> {
  final _fs = FirestoreService();
  final _titleCtrl = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  // Quick-add a note to trigger a stream event
  Future<void> _addQuickNote() async {
    if (_titleCtrl.text.trim().isEmpty) return;
    setState(() => _saving = true);
    try {
      await _fs.addNote(
        NoteModel(
          userId: widget.userId,
          title: _titleCtrl.text.trim(),
          body:
              'Added via stream screen at ${DateTime.now().toIso8601String()}',
        ),
      );
      _titleCtrl.clear();
    } finally {
      setState(() => _saving = false);
    }
  }

  Future<void> _delete(String id) async {
    await _fs.deleteNote(id);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Column(
      children: [
        // ── Explanation banner ───────────────────────────────────────────────
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: cs.primaryContainer,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const FirebaseBadge(label: 'Firestore · onSnapshot stream'),
              const SizedBox(height: 10),
              Text(
                'The list below is powered by a live Firestore stream.\n'
                'Add or delete notes — the UI updates instantly with NO manual refresh.',
                style: TextStyle(
                  color: cs.onPrimaryContainer,
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  '// In FirestoreService:\n'
                  'Stream<List<NoteModel>> notesStream(String uid) {\n'
                  '  return _db.collection(\'notes\')\n'
                  '    .where(\'userId\', isEqualTo: uid)\n'
                  '    .orderBy(\'createdAt\', descending: true)\n'
                  '    .snapshots()           // ← live stream\n'
                  '    .map((snap) => snap.docs\n'
                  '        .map(NoteModel.fromDoc).toList());\n'
                  '}\n\n'
                  '// In widget:\n'
                  'StreamBuilder<List<NoteModel>>(\n'
                  '  stream: firestoreService.notesStream(userId),\n'
                  '  builder: (context, snapshot) { ... },\n'
                  ')',
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 10,
                    color: Colors.lightGreenAccent,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),

        // ── Quick add ────────────────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _titleCtrl,
                  decoration: const InputDecoration(
                    hintText: 'Add a note to trigger a stream event…',
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: _saving ? null : _addQuickNote,
                child: _saving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.add),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // ── THE STREAM BUILDER ───────────────────────────────────────────────
        // This widget rebuilds AUTOMATICALLY whenever Firestore data changes.
        Expanded(
          child: StreamBuilder<List<NoteModel>>(
            stream: _fs.notesStream(widget.userId),
            builder: (context, snapshot) {
              // State 1: waiting for first data
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              // State 2: error from Firestore
              if (snapshot.hasError) {
                return Center(
                  child: Text(
                    'Stream error: ${snapshot.error}',
                    style: TextStyle(color: cs.error),
                  ),
                );
              }

              final notes = snapshot.data ?? [];

              // State 3: empty collection
              if (notes.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.stream, size: 48, color: Colors.grey.shade300),
                      const SizedBox(height: 12),
                      const Text('Stream connected · no notes yet'),
                      const Text(
                        'Add one above to see a live update',
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                );
              }

              // State 4: live data
              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: notes.length,
                itemBuilder: (_, i) {
                  final note = notes[i];
                  return Dismissible(
                    key: Key(note.id!),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      color: cs.errorContainer,
                      child: Icon(Icons.delete_outline, color: cs.error),
                    ),
                    onDismissed: (_) => _delete(note.id!),
                    child: Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: cs.primaryContainer,
                          child: Text(
                            '${i + 1}',
                            style: TextStyle(
                              color: cs.onPrimaryContainer,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        title: Text(
                          note.title,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        subtitle: note.createdAt != null
                            ? Text(
                                DateFormat.jm().format(note.createdAt!),
                                style: const TextStyle(fontSize: 12),
                              )
                            : null,
                        trailing: IconButton(
                          icon: Icon(
                            Icons.delete_outline,
                            color: cs.error,
                            size: 20,
                          ),
                          onPressed: () => _delete(note.id!),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
