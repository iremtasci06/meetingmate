import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:meetingmate/models/audio_model.dart';

class AudioService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final String? userId = FirebaseAuth.instance.currentUser?.uid;

  CollectionReference get notesCollection => _firestore
      .collection('kullanicilar')
      .doc(userId)
      .collection('notes');

  Future<AudioNote?> saveAudio(String id, AudioNote note, List<File> imageFiles) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return null;

    final noteId = note.id;
    List<String> imageUrls = [];

    try {
      // 1️⃣ Resimleri Storage'a yükle
      for (var file in imageFiles) {
        final ref = _storage
            .ref()
            .child('users/$userId/notes/$noteId/${DateTime.now().millisecondsSinceEpoch}');
        await ref.putFile(file);
        final url = await ref.getDownloadURL();
        imageUrls.add(url);
      }

      // 2️⃣ Firestore'a kaydet
      final noteMap = note.toMap()..['imageUrls'] = imageUrls;
      await notesCollection.doc(id).collection('downnote').add(noteMap);

      return AudioNote(
        id: noteId,
        title: note.title,
        notes: note.notes,
        imageUrls: imageUrls,
      );
    } catch (e) {
      print('Error saving audio: $e');
      return null;
    }
  }
  Future<AudioNote?> fetchAudioNote(String noteId) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return null;

    final doc = await FirebaseFirestore.instance
        .collection('kullanicilar')
        .doc(userId)
        .collection('notes')
        .doc(noteId)
        .get();

    if (!doc.exists) return null;

    final data = doc.data()!;
    return AudioNote(
      id: doc.id,
      title: data['title'] ?? '',
      notes: data['notes'] ?? '',
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
    );
  }
}
