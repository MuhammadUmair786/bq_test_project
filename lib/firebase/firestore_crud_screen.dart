import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'firebase_badge.dart';
import 'firestore_service.dart';
import 'note_model.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  FirestoreCRUDScreen
//  Demonstrates: addDoc, getDocs, updateDoc, deleteDoc, batch delete
// ─────────────────────────────────────────────────────────────────────────────

class FirestoreCRUDScreen extends StatefulWidget {
  final String userId;
  const FirestoreCRUDScreen({super.key, required this.userId});

  @override
  State<FirestoreCRUDScreen> createState() => _FirestoreCRUDScreenState();
}

class _FirestoreCRUDScreenState extends State<FirestoreCRUDScreen> {
  final _fs = FirestoreService();
  final _titleCtrl = TextEditingController();
  final _bodyCtrl = TextEditingController();
  final _tagCtrl = TextEditingController();

  List<NoteModel> _notes = [];
  bool _loading = false;
  bool _saving = false;
  NoteModel? _editingNote; // non-null = edit mode

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _bodyCtrl.dispose();
    _tagCtrl.dispose();
    super.dispose();
  }

  // ── READ (one-time fetch) ─────────────────────────────────────────────────
  Future<void> _loadNotes() async {
    setState(() => _loading = true);
    try {
      final notes = await _fs.getAllNotes(widget.userId);
      setState(() => _notes = notes);
    } finally {
      setState(() => _loading = false);
    }
  }

  // ── CREATE ────────────────────────────────────────────────────────────────
  Future<void> _save() async {
    if (_titleCtrl.text.trim().isEmpty) return;
    setState(() => _saving = true);

    final tags = _tagCtrl.text.trim().isEmpty
        ? <String>[]
        : _tagCtrl.text.split(',').map((t) => t.trim()).toList();

    try {
      if (_editingNote == null) {
        // ── addDoc: Firestore generates the ID ────────────────────────────
        final ref = await _fs.addNote(NoteModel(
          userId: widget.userId,
          title: _titleCtrl.text.trim(),
          body: _bodyCtrl.text.trim(),
          tags: tags,
        ));
        _showSnack('Note added! ID: ${ref.id}');
      } else {
        // ── updateDoc: only changes specified fields ───────────────────────
        await _fs.updateNote(
          _editingNote!.id!,
          title: _titleCtrl.text.trim(),
          body: _bodyCtrl.text.trim(),
        );
        _showSnack('Note updated');
      }
      _clearForm();
      await _loadNotes();
    } catch (e) {
      _showSnack('Error: $e', isError: true);
    } finally {
      setState(() => _saving = false);
    }
  }

  // ── DELETE ────────────────────────────────────────────────────────────────
  Future<void> _delete(NoteModel note) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete note?'),
        content: Text('"${note.title}" will be permanently deleted.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed != true) return;

    // ── deleteDoc ──────────────────────────────────────────────────────────
    await _fs.deleteNote(note.id!);
    _showSnack('Deleted');
    await _loadNotes();
  }

  void _startEdit(NoteModel note) {
    setState(() {
      _editingNote = note;
      _titleCtrl.text = note.title;
      _bodyCtrl.text = note.body;
      _tagCtrl.text = note.tags.join(', ');
    });
  }

  void _clearForm() {
    setState(() => _editingNote = null);
    _titleCtrl.clear();
    _bodyCtrl.clear();
    _tagCtrl.clear();
  }

  void _showSnack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: isError ? Colors.red : null,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const FirebaseBadge(label: 'cloud_firestore · CRUD'),
        const SizedBox(height: 16),

        // ── Form card ──────────────────────────────────────────────────────
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _editingNote == null
                      ? 'Add document (addDoc)'
                      : 'Edit document (updateDoc)',
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 15),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _titleCtrl,
                  decoration: const InputDecoration(
                      labelText: 'Title', prefixIcon: Icon(Icons.title)),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _bodyCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                      labelText: 'Body',
                      prefixIcon: Icon(Icons.notes_outlined),
                      alignLabelWithHint: true),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _tagCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Tags (comma separated)',
                    prefixIcon: Icon(Icons.tag_outlined),
                    helperText: 'e.g. flutter, firebase, dart',
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        onPressed: _saving ? null : _save,
                        child: _saving
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: Colors.white))
                            : Text(_editingNote == null
                                ? 'addDoc()'
                                : 'updateDoc()'),
                      ),
                    ),
                    if (_editingNote != null) ...[
                      const SizedBox(width: 8),
                      OutlinedButton(
                          onPressed: _clearForm, child: const Text('Cancel')),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        // ── Notes list ─────────────────────────────────────────────────────
        Row(
          children: [
            Text('Collection: notes (${_notes.length})',
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: cs.onSurfaceVariant)),
            const Spacer(),
            IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: _loadNotes,
                tooltip: 'getDocs()'),
          ],
        ),
        const SizedBox(height: 8),

        if (_loading)
          const Center(child: CircularProgressIndicator())
        else if (_notes.isEmpty)
          _EmptyState()
        else
          ..._notes.map((note) => _NoteCard(
                note: note,
                onEdit: () => _startEdit(note),
                onDelete: () => _delete(note),
              )),
      ],
    );
  }
}

class _NoteCard extends StatelessWidget {
  final NoteModel note;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _NoteCard(
      {required this.note, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                    child: Text(note.title,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 15))),
                IconButton(
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    onPressed: onEdit,
                    tooltip: 'updateDoc'),
                IconButton(
                    icon: Icon(Icons.delete_outline, size: 18, color: cs.error),
                    onPressed: onDelete,
                    tooltip: 'deleteDoc'),
              ],
            ),
            if (note.body.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(note.body,
                  style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis),
            ],
            if (note.tags.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                children: note.tags
                    .map((t) => Chip(
                          label: Text(t, style: const TextStyle(fontSize: 11)),
                          padding: EdgeInsets.zero,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ))
                    .toList(),
              ),
            ],
            const SizedBox(height: 8),
            Text(
              'ID: ${note.id}',
              style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 10,
                  color: cs.onSurfaceVariant),
            ),
            if (note.createdAt != null)
              Text(
                'Created: ${DateFormat.yMMMd().add_jm().format(note.createdAt!)}',
                style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
              ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 40),
          Icon(Icons.library_books_outlined,
              size: 48, color: Colors.grey.shade400),
          const SizedBox(height: 12),
          Text('No notes yet', style: TextStyle(color: Colors.grey.shade500)),
          const SizedBox(height: 4),
          Text('Add your first document above',
              style: TextStyle(color: Colors.grey.shade400, fontSize: 13)),
        ],
      ),
    );
  }
}
