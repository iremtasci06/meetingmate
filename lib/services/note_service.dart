import 'package:Notlarim/models/notes_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class NoteServicee {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String? userId = FirebaseAuth.instance.currentUser?.uid;
  CollectionReference get notesCollection => _firestore
      .collection('kullanicilar')
      .doc(userId)
      .collection('notes');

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
  }

  // Tüm notları DateTime -> String map şeklinde getirir
  Future<Map<DateTime, String>> getAllNotes() async {
    if (userId == null) return {};

    final snapshot = await notesCollection
        .orderBy('createdAt', descending: true)
        .get();

    Map<DateTime, String> notesMap = {};

    for (var doc in snapshot.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;

      DateTime? date;

      // Firestore'da createdAt Timestamp ise:
      if (data['createdAt'] is Timestamp) {
        date = (data['createdAt'] as Timestamp).toDate();
      }
      // Eğer String olarak tutuluyorsa:
      else if (data['createdAt'] is String) {
        date = DateTime.tryParse(data['createdAt'] as String);
      }

      if (date == null) continue;

      // Gün/ay/yıl dışında saat, dakika, saniyeyi sıfırla
      final normalizedDate = DateTime(date.year, date.month, date.day);

      final note = data['note'] as String? ?? '';
      notesMap[normalizedDate] = note;
    }

    return notesMap;
  }

  // Eski (bugünden önceki) notları getirir
  List<Note> _pastNotes = [];
  List<Note> get pastNotes => _pastNotes;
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
  }

  // Bugünün notlarını getirir
  List<Note> _todayNotes = [];
  List<Note> get todayNotes => _todayNotes;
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

  }

  // Belirli tarih aralığındaki notları getirir
  List<Note> _chooiseNotes = [];
  List<Note> get chooiseNotes => _chooiseNotes;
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
  }

  Future<void> deleteNoteById(String noteId) async {
    if (userId == null) return;

    try {
      final noteDocRef = notesCollection.doc(noteId);

      // 1️⃣ Alt koleksiyon olan 'downnote' belgesini sil
      final downnoteSnapshot = await noteDocRef.collection('downnote').get();
      for (var doc in downnoteSnapshot.docs) {
        await doc.reference.delete();
      }

      final folderRef = FirebaseStorage.instance.ref().child("users/$userId/gorevler_notlar/$noteId");
      final files = await folderRef.listAll();
      for (var item in files.items) {
        await item.delete();
      }

      // 2️⃣ Üst note belgesini sil
      await noteDocRef.delete();

      // 3️⃣ Local listeden kaldır
      _chooiseNotes.removeWhere((note) => note.id == noteId);

    } catch (e) {
      print('Not silinirken hata oluştu: $e');
    }
  }
  Future<void> deleteAllNotes() async {
    if (userId == null) return;

    try {
      // Firestore'daki tüm notları getir
      final snapshot = await notesCollection.get();

      for (var noteDoc in snapshot.docs) {
        // Alt koleksiyonları (downnote) sil
        final downnoteSnapshot = await noteDoc.reference.collection('downnote').get();
        for (var downnote in downnoteSnapshot.docs) {
          await downnote.reference.delete();
        }

        // Üst notu sil
        await noteDoc.reference.delete();
      }

      // Local listeleri temizle
      _todayNotes.clear();
      _chooiseNotes.clear();
      _pastNotes.clear();

      print('Tüm notlar başarıyla silindi.');
    } catch (e) {
      print('Tüm notlar silinirken hata oluştu: $e');
    }
  }

}