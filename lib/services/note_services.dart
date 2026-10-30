import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class NoteServices {
  final supaNote = Supabase.instance.client;

  // create

  Future<void> createNote({
    required String title,
    required String content,
  }) async {
    final response = await supaNote.from('notes').insert({
      'title': title,
      'content': content,
    });
    print(response);
  }

  // Read

  Future<List<Map<String, dynamic>>> readNote() async {
    final response = await supaNote.from('notes').select();
    print(response);
    return response;
  }
  // Update

  Future<void> updateNote({
    required String title,
    required String content,
    required String id,
  }) async {
    final response = await supaNote
        .from('notes')
        .update({
          'title': title,
          'content': content,
          'updated_at': DateTime.now().toString(),
        })
        .eq('id', id);
    print(response);
  }

  // Delete
  Future<void> delete({required String id}) async {
    final response = await supaNote.from('notes').delete().eq('id', id);
    print(response);
  }

  // Upload Image

  Future<String> uplaodImage(File file) async {
    String uuid = Uuid().v4();
    String ext = file.path.split('.').last;
    final response = await supaNote.storage
        .from('notes')
        .upload('public/$uuid.$ext', file);
    return response;
  }

  // Get Image
  String getImageUrl(String imagePath) {
    return supaNote.storage.from('notes').getPublicUrl(imagePath);
  }
}
