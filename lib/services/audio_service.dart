import 'dart:io';
import 'package:Notlarim/models/audio_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AudioService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final String? userId = FirebaseAuth.instance.currentUser?.uid;
  CollectionReference get notesCollection =>
      _firestore.collection('kullanicilar').doc(userId).collection('notes');

  Future<AudioNote?> saveAudio(
    String id,
    AudioNote note,
    List<File> imageFiles,
  ) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return null;

    final noteId = note.id;

    try {
      List<String> newUrls = [];
      // 1) Eski resimleri al
      final docRef = notesCollection.doc(id).collection('downnote');
      final snapshot = await docRef.get();

      List<String> oldUrls = [];
      if (snapshot.docs.isNotEmpty) {
        final data = snapshot.docs.first.data();
        oldUrls = List<String>.from(data['imageUrls'] ?? []);
      }

      // 2) Yeni resimleri upload et
      for (var file in imageFiles) {
        final ref = _storage.ref().child(
          'users/$userId/notes/$noteId/${DateTime.now().millisecondsSinceEpoch}',
        );
        await ref.putFile(file);
        final url = await ref.getDownloadURL();
        newUrls.add(url);
      }

      // 3) Eski + yeni resimleri birleştir
      final allUrls = [...oldUrls, ...newUrls];

      final noteMap = note.toMap()..['imageUrls'] = allUrls;

      if (snapshot.docs.isNotEmpty) {
        // Güncelle
        final firstDoc = snapshot.docs.first.reference;
        await firstDoc.update(noteMap);
      } else {
        // Yoksa kaydet
        await docRef.add(noteMap);
      }

      return AudioNote(
        id: noteId,
        title: note.title,
        notes: note.notes,
        imageUrls: allUrls,
        font: note.font,
        textcolor: note.textcolor,
        titlecolor: note.titlecolor,
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error saving audio: $e');
      }
      return null;
    }
  }

  Future<AudioNote?> fetchAudioNote(String noteId) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return null;

    // Alt koleksiyondaki tüm dokümanları çek
    final snapshot =
        await FirebaseFirestore.instance
            .collection('kullanicilar')
            .doc(userId)
            .collection('notes')
            .doc(noteId)
            .collection('downnote')
            .get();

    if (snapshot.docs.isEmpty) return null; // Alt doküman yoksa null döner

    // İster en son eklenen dokümanı al
    final lastDoc = snapshot.docs.last;
    final data = lastDoc.data();

    return AudioNote(
      id: lastDoc.id,
      title: data['title'] ?? '',
      notes: data['notes'] ?? '',
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
      font: data['font'] ?? 'Roboto',
      textcolor: data['textcolor'] ?? 0xFF000000,
      titlecolor: data['titlecolor'] ?? 0xFF000000,
    );
  }

  Future<void> deleteNoteById(String noteId, String url) async {
    if (userId == null) return;

    try {
      // Alt koleksiyondaki tek belgeyi al
      final snapshot =
          await notesCollection.doc(noteId).collection('downnote').get();

      if (snapshot.docs.isNotEmpty) {
        final downnoteDoc = snapshot.docs.first; // tek belgeyi al
        await downnoteDoc.reference.update({
          'imageUrls': FieldValue.arrayRemove([url]),
        });
      }
      final ref = FirebaseStorage.instance.refFromURL(url);
      await ref.delete();
    } catch (e) {
      print('Not silinirken hata oluştu: $e');
    }
  }
}
