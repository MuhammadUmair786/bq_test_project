import 'dart:io';
import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  StorageService
//  Demonstrates:
//    • uploadFile with progress stream
//    • getDownloadURL
//    • listFiles (list all files in a folder)
//    • deleteFile
// ─────────────────────────────────────────────────────────────────────────────

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final _uuid = const Uuid();

  // ── UPLOAD FILE ───────────────────────────────────────────────────────────
  // Returns a UploadTask so callers can listen to progress.
  //
  // Usage:
  //   final task = storageService.uploadFile(file, userId: uid);
  //   task.snapshotEvents.listen((snap) {
  //     final progress = snap.bytesTransferred / snap.totalBytes;
  //   });
  //   final url = await (await task).ref.getDownloadURL();
  //
  UploadTask uploadFile(File file, {required String userId}) {
    final ext = p.extension(file.path); // e.g. ".jpg"
    final fileName = '${_uuid.v4()}$ext'; // unique name
    final ref = _storage.ref('uploads/$userId/$fileName');

    // putFile streams the file in chunks and gives you progress events
    return ref.putFile(
      file,
      SettableMetadata(
        contentType: _mimeType(ext),
        customMetadata: {'uploadedBy': userId},
      ),
    );
  }

  // Upload from raw bytes (useful for web or picked files)
  UploadTask uploadBytes(
    List<int> bytes,
    String fileName, {
    required String userId,
  }) {
    final ref = _storage.ref('uploads/$userId/$fileName');
    return ref.putData(
      bytes as Uint8List? ?? Uint8List.fromList(bytes),
      SettableMetadata(contentType: _mimeType(p.extension(fileName))),
    );
  }

  // ── GET DOWNLOAD URL ──────────────────────────────────────────────────────
  // Must be called AFTER upload completes.
  Future<String> getDownloadURL(String storagePath) async {
    return await _storage.ref(storagePath).getDownloadURL();
  }

  // ── LIST FILES ────────────────────────────────────────────────────────────
  // Lists all files inside a folder. Pagination supported via nextPageToken.
  Future<List<Reference>> listFiles(String userId) async {
    final result = await _storage.ref('uploads/$userId').listAll();
    return result.items; // each item is a Reference with .name and .fullPath
  }

  // ── DELETE FILE ───────────────────────────────────────────────────────────
  Future<void> deleteFile(String storagePath) async {
    await _storage.ref(storagePath).delete();
  }

  // ── METADATA ─────────────────────────────────────────────────────────────
  Future<FullMetadata> getMetadata(String storagePath) async {
    return await _storage.ref(storagePath).getMetadata();
  }

  // ── MIME TYPE HELPER ──────────────────────────────────────────────────────
  String _mimeType(String ext) {
    const map = {
      '.jpg': 'image/jpeg',
      '.jpeg': 'image/jpeg',
      '.png': 'image/png',
      '.gif': 'image/gif',
      '.pdf': 'application/pdf',
      '.mp4': 'video/mp4',
      '.txt': 'text/plain',
    };
    return map[ext.toLowerCase()] ?? 'application/octet-stream';
  }
}
