import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/tutor_book.dart';

class BookService {
  final SupabaseClient _client = Supabase.instance.client;

  String get currentUserId {
    final session = _client.auth.currentSession;
    if (session == null) {
      throw StateError('No authenticated user session found.');
    }
    return session.user.id;
  }

  Future<List<TutorBook>> fetchMyBooks() async {
    try {
        final response = await _client
          .from('tutor_books')
          .select()
          .eq('tutor_id', currentUserId)
          .order('created_at', ascending: false);

        final rows = (response as List).cast<Map<String, dynamic>>();
        return rows.map(TutorBook.fromJson).toList();
    } on PostgrestException catch (error) {
      throw Exception('Failed to load books: ${error.message}');
    } catch (error) {
      throw Exception('Failed to load books: $error');
    }
  }

  Future<void> createBook(TutorBook book) async {
    try {
      await _client.from('tutor_books').insert(book.toJson());
    } on PostgrestException catch (error) {
      throw Exception('Failed to create book: ${error.message}');
    } catch (error) {
      throw Exception('Failed to create book: $error');
    }
  }

  Future<void> updateBook(String id, TutorBook book) async {
    try {
      await _client.from('tutor_books').update(book.toJson()).eq('id', id);
    } on PostgrestException catch (error) {
      throw Exception('Failed to update book: ${error.message}');
    } catch (error) {
      throw Exception('Failed to update book: $error');
    }
  }

  Future<void> deleteBook(String id) async {
    try {
      await _client.from('tutor_books').delete().eq('id', id);
    } on PostgrestException catch (error) {
      throw Exception('Failed to delete book: ${error.message}');
    } catch (error) {
      throw Exception('Failed to delete book: $error');
    }
  }

  Future<void> incrementDownloads(String id, int currentCount) async {
    try {
      await _client
          .from('tutor_books')
          .update({'downloads': currentCount + 1})
          .eq('id', id);
    } catch (error) {
      debugPrint('Analytics error: $error');
    }
  }

  Future<void> incrementReads(String id, int currentCount) async {
    try {
      await _client
          .from('tutor_books')
          .update({'reads': currentCount + 1})
          .eq('id', id);
    } catch (error) {
      debugPrint('Analytics error: $error');
    }
  }

  Future<String?> uploadBookFile(String fileName, Uint8List fileBytes) async {
    try {
      final safeFileName = _makeSafeFileName(fileName);
      final String path = 'files/$currentUserId/${DateTime.now().millisecondsSinceEpoch}_$safeFileName';
      await _client.storage.from('book-attachments').uploadBinary(
            path,
            fileBytes,
            fileOptions: FileOptions(upsert: true, contentType: _getMimeType(fileName)),
          );

      return _client.storage.from('book-attachments').getPublicUrl(path);
    } catch (error) {
      debugPrint('File upload failed: $error');
      return null;
    }
  }

  Future<String?> uploadCoverImage(String fileName, Uint8List fileBytes) async {
    try {
      final safeFileName = _makeSafeFileName(fileName);
      final path = 'covers/$currentUserId/${DateTime.now().millisecondsSinceEpoch}_$safeFileName';
      await _client.storage.from('covers').uploadBinary(
            path,
            fileBytes,
            fileOptions: FileOptions(upsert: true, contentType: _getMimeType(fileName)),
          );

      return _client.storage.from('covers').getPublicUrl(path);
    } catch (error) {
      debugPrint('Cover image upload failed: $error');
      return null;
    }
  }

  String _makeSafeFileName(String fileName) {
    return fileName.replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
  }

  String _getMimeType(String fileName) {
    final lower = fileName.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return 'image/jpeg';
    if (lower.endsWith('.pdf')) return 'application/pdf';
    return 'application/octet-stream';
  }
}
