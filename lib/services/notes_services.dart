import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:meetingmate/models/notes_model.dart';

class NoteService extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String? userId = FirebaseAuth.instance.currentUser?.uid;
  CollectionReference get notesCollection => _firestore
      .collection('kullanicilar')
      .doc(userId)
      .collection('notes');

  // Yerel cache - farklı amaçlar için liste tutabilirsiniz
  List<Note> _chooiseNotes = [];
  List<Note> get chooiseNotes => _chooiseNotes;

  List<Note> _pastNotes = [];
  List<Note> get pastNotes => _pastNotes;

  List<Note> _todayNotes = [];
  List<Note> get todayNotes => _todayNotes;

  // Yeni not ekleme
  Future<void > saveNote(Note note) async {
    if (userId == null) return;

    final docRef = await notesCollection.add(note.toMap());

    final savedNote = Note(
      id: docRef.id,
      createdAt: note.createdAt,
      note: note.note,
    );

    _chooiseNotes.add(savedNote);
    notifyListeners();
  }

  // Tüm notları DateTime -> String map şeklinde getirir
  Future<Map<DateTime, String>> getAllNotes() async {
    if (userId == null) return {};

    final snapshot = await notesCollection.orderBy('createdAt', descending: true).get();

    Map<DateTime, String> notesMap = {};
    for (var doc in snapshot.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;

      final createdAtStr = data['createdAt'] as String?;
      if (createdAtStr == null || createdAtStr.isEmpty) continue;

      final date = DateTime.tryParse(createdAtStr);
      if (date == null) continue;

      final note = data['note'] as String? ?? '';
      notesMap[date] = note;
    }

    return notesMap;
  }

  // Eski (bugünden önceki) notları getirir
  Future<void> fetchPastNotes() async {
    if (userId == null) return;

    final today = DateTime.now();
    final todayDateOnly = DateTime(today.year, today.month, today.day);

    final snapshot = await notesCollection.get();

    List<Note> notesList = [];

    for (var doc in snapshot.docs) {
      try {
        final note = Note.fromDocument(doc);
        final noteDateOnly = DateTime(
          note.createdAt.year,
          note.createdAt.month,
          note.createdAt.day,
        );

        if (noteDateOnly.isBefore(todayDateOnly)) {
          notesList.add(note);
        }
      } catch (_) {
        continue;
      }
    }

    _pastNotes = notesList;
    notifyListeners();
  }

  // Bugünün notlarını getirir
  Future<void> fetchTodayNotes() async {
    if (userId == null) return;

    final now = DateTime.now();

    final snapshot = await notesCollection.get();

    List<Note> notesList = [];

    for (var doc in snapshot.docs) {
      try {
        final note = Note.fromDocument(doc);
        final createdAt = note.createdAt;
        if (createdAt.year == now.year &&
            createdAt.month == now.month &&
            createdAt.day == now.day) {
          notesList.add(note);
        }
      } catch (_) {
        continue;
      }
    }

    _todayNotes = notesList;
    notifyListeners();
  }

  // Belirli tarih aralığındaki notları getirir
  Future<void> fetchChooiseNotes(DateTime time) async {
    if (userId == null) return;

    final startOfDay = DateTime(time.year, time.month, time.day);
    final endOfDay = startOfDay.add(Duration(days: 1));

    final snapshot = await notesCollection
                    .where('createdAt', isGreaterThanOrEqualTo: startOfDay.toIso8601String())
                    .where('createdAt', isLessThan: endOfDay.toIso8601String())
                    .get();

    List<Note> notesList = [];

    for (var doc in snapshot.docs) {
      try {
        final note = Note.fromDocument(doc);
        notesList.add(note);
      } catch (_) {
        continue;
      }
    }

    _chooiseNotes = notesList;
    notifyListeners();
  }

  // Tek notu id ile siler
  Future<void> deleteNoteById(String id) async {
    if (userId == null) return;

    try {
      await notesCollection.doc(id).delete();

      _chooiseNotes.removeWhere((note) => note.id == id);
      notifyListeners();
    } catch (e) {
      print('Not silinirken hata oluştu: $e');
    }
  }

  // Tüm notları siler (dikkatli kullanın)
  Future<void> deleteAllNotes() async {
    if (userId == null) return;

    try {
      final snapshot = await notesCollection.get();

      for (var doc in snapshot.docs) {
        await doc.reference.delete();
      }

      _chooiseNotes.clear();
      notifyListeners();
    } catch (e) {
      print('Not silinirken hata oluştu: $e');
    }
  }
}
