import 'package:bq_test_project/13_firebase/event_model_firestore.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

/// Events home screen using Firestore + StreamBuilder.
///
/// Shows three lists:
/// 1) All events
/// 2) Events created by the current user
/// 3) Events the current user has joined
///
/// Firestore create / join logic lives in this same file (no separate service).
class EventsHomeFirestoreStreamBuilder extends StatefulWidget {
  const EventsHomeFirestoreStreamBuilder({super.key});

  @override
  State<EventsHomeFirestoreStreamBuilder> createState() =>
      _EventsHomeFirestoreStreamBuilderState();
}

class _EventsHomeFirestoreStreamBuilderState
    extends State<EventsHomeFirestoreStreamBuilder> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  String get _uid => FirebaseAuth.instance.currentUser?.uid ?? '';
  String get _email => FirebaseAuth.instance.currentUser?.email ?? '';

  Future<void> _createEvent() async {
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();
    if (title.isEmpty) return;

    final event = EventModelFirestore(
      id: "",
      title: title,
      description: description,
      createdByUid: _uid,
      createdByEmail: _email,
      joinedUserIds: [_uid], // creator is joined by default
      createdAt: DateTime.now(),
    );

    await FirebaseFirestore.instance.collection('events').add(event.toMap());

    _titleController.clear();
    _descriptionController.clear();
    if (mounted) Navigator.pop(context);
  }

  Future<void> _joinEvent(String eventId) async {
    await FirebaseFirestore.instance.collection('events').doc(eventId).update({
      'joinedUserIds': FieldValue.arrayUnion([_uid]),
    });
  }

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
    if (!mounted) return;
    Navigator.pop(context);
  }

  void _showCreateDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Create Event'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(onPressed: _createEvent, child: const Text('Save')),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Firebase Events'),
          actions: [
            IconButton(
              onPressed: _logout,
              icon: const Icon(Icons.logout),
              tooltip: 'Logout',
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Created'),
              Tab(text: 'Joined'),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _showCreateDialog,
          child: const Icon(Icons.add),
        ),
        // StreamBuilder listens to Firestore `events` collection in real time
        body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection('events').snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            final List<QueryDocumentSnapshot<Object?>> docs =
                snapshot.data?.docs ?? [];

            final List<EventModelFirestore> events = docs
                .map(
                  (doc) => EventModelFirestore.fromMap(
                    doc.id,
                    doc.data() as Map<String, dynamic>,
                  ),
                )
                .toList();

            // Sort newest first on the client (avoids needing a composite index)
            events.sort((a, b) => b.createdAt.compareTo(a.createdAt));

            final allEvents = events;

            final createdEvents = events
                .where((e) => e.createdByUid == _uid)
                .toList();

            final joinedEvents = events
                .where((e) => e.joinedUserIds.contains(_uid))
                .toList();

            return TabBarView(
              children: [
                _EventList(
                  events: allEvents,
                  currentUid: _uid,
                  onJoin: _joinEvent,
                ),
                _EventList(
                  events: createdEvents,
                  currentUid: _uid,
                  onJoin: _joinEvent,
                ),
                _EventList(
                  events: joinedEvents,
                  currentUid: _uid,
                  onJoin: _joinEvent,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _EventList extends StatelessWidget {
  final List<EventModelFirestore> events;
  final String currentUid;
  final Future<void> Function(String eventId) onJoin;

  const _EventList({
    required this.events,
    required this.currentUid,
    required this.onJoin,
  });

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return const Center(child: Text('No events yet'));
    }

    return ListView.builder(
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        final alreadyJoined = event.joinedUserIds.contains(currentUid);

        return ListTile(
          title: Text(event.title),
          subtitle: Text(
            '${event.description}\n'
            'By: ${event.createdByEmail}\n'
            'Joined: ${event.joinedUserIds.length} user(s)',
          ),
          isThreeLine: true,
          trailing: alreadyJoined
              ? const Text('Joined')
              : TextButton(
                  onPressed: () => onJoin(event.id),
                  child: const Text('Join'),
                ),
        );
      },
    );
  }
}
