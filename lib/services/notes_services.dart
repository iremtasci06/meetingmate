import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class NoteService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String? userId = FirebaseAuth.instance.currentUser?.uid;

  /// Belirli bir güne not kaydeder (gün formatı: yyyy-MM-dd)
  Future<void> saveNote(DateTime date, String note) async {
    if (userId == null) return;

    final String formattedDate = _formatDate(date);

    await _firestore
        .collection('kullanicilar')
        .doc(userId)
        .collection('notes')
        .doc(formattedDate)
        .set({'note': note});
  }

  /// Belirli bir günden not getirir
  Future<String?> getNote(DateTime date) async {
    if (userId == null) return null;

    final String formattedDate = _formatDate(date);

    final snapshot = await _firestore
        .collection('kullanicilar')
        .doc(userId)
        .collection('notes')
        .doc(formattedDate)
        .get();

    if (snapshot.exists) {
      return snapshot.data()?['note'];
    }
    return null;
  }

  /// Tüm notları getir (harita: {tarih: not})
  Future<Map<DateTime, String>> getAllNotes() async {
    if (userId == null) return {};

    final snapshot = await _firestore
        .collection('kullanicilar')
        .doc(userId)
        .collection('notes')
        .get();

    Map<DateTime, String> notesMap = {};
    for (var doc in snapshot.docs) {
      DateTime date = DateTime.parse(doc.id);
      String note = doc.data()['note'];
      notesMap[date] = note;
    }

    return notesMap;
  }

  String _formatDate(DateTime date) {
    return "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }
}
