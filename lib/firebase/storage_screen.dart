import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

import 'firebase_badge.dart';
import 'storage_service.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  StorageScreen
//  Demonstrates:
//    • file_picker → pick any file
//    • uploadBytesResumable → upload with real progress
//    • listAll → list files in a folder
//    • getDownloadURL → get a public URL
//    • delete → remove a file
// ─────────────────────────────────────────────────────────────────────────────

class StorageScreen extends StatefulWidget {
  final String userId;
  const StorageScreen({super.key, required this.userId});

  @override
  State<StorageScreen> createState() => _StorageScreenState();
}

class _StorageScreenState extends State<StorageScreen> {
  final _storageService = StorageService();

  PlatformFile? _pickedFile;
  UploadTask? _uploadTask;
  double _progress = 0;
  bool _uploading = false;

  List<Reference> _files = [];
  bool _loadingFiles = false;

  @override
  void initState() {
    super.initState();
    _listFiles();
  }

  // ── Pick file ─────────────────────────────────────────────────────────────
  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      withData: true, // load bytes into memory (needed for web too)
    );
    if (result != null) {
      setState(() => _pickedFile = result.files.first);
    }
  }

  // ── Upload with progress ──────────────────────────────────────────────────
  Future<void> _upload() async {
    if (_pickedFile == null) return;
    setState(() {
      _uploading = true;
      _progress = 0;
    });

    try {
      final file = File(_pickedFile!.path!);

      // Returns an UploadTask — we can watch its progress stream
      final task = _storageService.uploadFile(file, userId: widget.userId);
      setState(() => _uploadTask = task);

      // ── Listen to upload progress ──────────────────────────────────────
      task.snapshotEvents.listen((snap) {
        final pct = snap.bytesTransferred / snap.totalBytes;
        setState(() => _progress = pct);
      });

      // Wait for the upload to complete
      final snapshot = await task;

      // Get the public download URL
      final url = await snapshot.ref.getDownloadURL();

      _showSnack('Uploaded! URL: $url');
      setState(() {
        _pickedFile = null;
        _uploading = false;
        _progress = 0;
      });
      await _listFiles();
    } catch (e) {
      _showSnack('Upload failed: $e', isError: true);
      setState(() => _uploading = false);
    }
  }

  // ── Cancel upload ─────────────────────────────────────────────────────────
  void _cancelUpload() {
    _uploadTask?.cancel();
    setState(() {
      _uploading = false;
      _progress = 0;
      _pickedFile = null;
    });
  }

  // ── List files ────────────────────────────────────────────────────────────
  Future<void> _listFiles() async {
    setState(() => _loadingFiles = true);
    try {
      final files = await _storageService.listFiles(widget.userId);
      setState(() => _files = files);
    } finally {
      setState(() => _loadingFiles = false);
    }
  }

  // ── Get download URL ──────────────────────────────────────────────────────
  Future<void> _getUrl(Reference ref) async {
    final url = await _storageService.getDownloadURL(ref.fullPath);
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Download URL'),
        content: SelectableText(url,
            style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'))
        ],
      ),
    );
  }

  // ── Delete ────────────────────────────────────────────────────────────────
  Future<void> _delete(Reference ref) async {
    await _storageService.deleteFile(ref.fullPath);
    _showSnack('Deleted ${ref.name}');
    await _listFiles();
  }

  void _showSnack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: isError ? Colors.red : null,
    ));
  }

  // ── Metadata ──────────────────────────────────────────────────────────────
  Future<void> _showMeta(Reference ref) async {
    final meta = await _storageService.getMetadata(ref.fullPath);
    if (!mounted) return;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('File metadata',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
            const SizedBox(height: 14),
            _MetaRow('Name', meta.name),
            _MetaRow('Size', '${(meta.size ?? 0) ~/ 1024} KB'),
            _MetaRow('Type', meta.contentType ?? '-'),
            _MetaRow('Created', meta.timeCreated?.toLocal().toString() ?? '-'),
            _MetaRow('Updated', meta.updated?.toLocal().toString() ?? '-'),
            _MetaRow('Path', meta.fullPath),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const FirebaseBadge(label: 'firebase_storage · Upload & Download'),
        const SizedBox(height: 16),

        // ── Upload card ────────────────────────────────────────────────────
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Upload file',
                    style:
                        TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                const SizedBox(height: 12),

                // File picker area
                GestureDetector(
                  onTap: _pickedFile == null ? _pickFile : null,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: _pickedFile != null
                            ? cs.primary
                            : Colors.grey.shade300,
                        style: BorderStyle.solid,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      color: _pickedFile != null
                          ? cs.primaryContainer.withValues(alpha: 0.3)
                          : null,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _pickedFile != null
                              ? Icons.insert_drive_file_outlined
                              : Icons.upload_file_outlined,
                          color: _pickedFile != null ? cs.primary : Colors.grey,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _pickedFile != null
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                      Text(_pickedFile!.name,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w500)),
                                      Text(
                                          '${(_pickedFile!.size / 1024).toStringAsFixed(1)} KB',
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: cs.onSurfaceVariant)),
                                    ])
                              : const Text('Tap to pick a file',
                                  style: TextStyle(color: Colors.grey)),
                        ),
                        if (_pickedFile != null)
                          IconButton(
                              icon: const Icon(Icons.close, size: 18),
                              onPressed: () =>
                                  setState(() => _pickedFile = null)),
                      ],
                    ),
                  ),
                ),

                // Progress bar
                if (_uploading) ...[
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                      value: _progress, borderRadius: BorderRadius.circular(4)),
                  const SizedBox(height: 6),
                  Text(
                      '${(_progress * 100).toStringAsFixed(0)}% transferred  (bytesTransferred / totalBytes)',
                      style: TextStyle(
                          fontSize: 11,
                          fontFamily: 'monospace',
                          color: cs.onSurfaceVariant)),
                ],

                const SizedBox(height: 14),
                Row(
                  children: [
                    if (!_uploading)
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _pickedFile == null ? null : _upload,
                          icon:
                              const Icon(Icons.cloud_upload_outlined, size: 18),
                          label: const Text('uploadBytesResumable()'),
                        ),
                      ),
                    if (_uploading) ...[
                      const Expanded(child: SizedBox()),
                      OutlinedButton(
                          onPressed: _cancelUpload,
                          child: const Text('Cancel upload')),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        // ── File list ──────────────────────────────────────────────────────
        Row(
          children: [
            Text('Uploaded files (${_files.length})',
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: cs.onSurfaceVariant)),
            const Spacer(),
            IconButton(
                icon: const Icon(Icons.refresh, size: 20),
                onPressed: _listFiles,
                tooltip: 'listAll()'),
          ],
        ),
        const SizedBox(height: 8),

        if (_loadingFiles)
          const Center(child: CircularProgressIndicator())
        else if (_files.isEmpty)
          Center(
              child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 32),
            child: Text('No files uploaded yet',
                style: TextStyle(color: cs.onSurfaceVariant)),
          ))
        else
          ..._files.map((ref) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: cs.secondaryContainer,
                    child: Icon(_fileIcon(ref.name),
                        size: 18, color: cs.onSecondaryContainer),
                  ),
                  title: Text(ref.name,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w500)),
                  subtitle: Text('gs://${ref.bucket}/${ref.fullPath}',
                      style: const TextStyle(
                          fontFamily: 'monospace', fontSize: 10),
                      overflow: TextOverflow.ellipsis),
                  trailing: PopupMenuButton<String>(
                    onSelected: (v) {
                      if (v == 'url') _getUrl(ref);
                      if (v == 'meta') _showMeta(ref);
                      if (v == 'delete') _delete(ref);
                    },
                    itemBuilder: (_) => [
                      const PopupMenuItem(
                          value: 'url',
                          child: ListTile(
                              leading: Icon(Icons.link),
                              title: Text('getDownloadURL()'))),
                      const PopupMenuItem(
                          value: 'meta',
                          child: ListTile(
                              leading: Icon(Icons.info_outline),
                              title: Text('getMetadata()'))),
                      const PopupMenuItem(
                          value: 'delete',
                          child: ListTile(
                              leading: Icon(Icons.delete_outline),
                              title: Text('deleteObject()'))),
                    ],
                  ),
                ),
              )),
      ],
    );
  }

  IconData _fileIcon(String name) {
    if (name.endsWith('.jpg') ||
        name.endsWith('.png') ||
        name.endsWith('.jpeg')) return Icons.image_outlined;
    if (name.endsWith('.pdf')) return Icons.picture_as_pdf_outlined;
    if (name.endsWith('.mp4') || name.endsWith('.mov'))
      return Icons.video_file_outlined;
    return Icons.insert_drive_file_outlined;
  }
}

class _MetaRow extends StatelessWidget {
  final String label;
  final String value;
  const _MetaRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
              width: 80,
              child: Text(label,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600))),
          Expanded(
              child: Text(value,
                  style:
                      const TextStyle(fontSize: 13, fontFamily: 'monospace'))),
        ],
      ),
    );
  }
}
