import 'package:cloud_firestore/cloud_firestore.dart';

class Note {
  final String id;            // Firestore documentId
  final DateTime createdAt;
  final String note;

  Note({
    required this.id,
    required this.createdAt,
    required this.note,
  });

  // Firestore'dan gelen DocumentSnapshot'tan Note objesi oluşturma
  factory Note.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Note(
      id: doc.id,
      createdAt: DateTime.parse(data['createdAt']),
      note: data['note'] ?? '',
    );
  }

  // Eğer sadece Map varsa ve docId'yi ayrı alıyorsanız:
  factory Note.fromMap(String id, Map<String, dynamic> map) {
    return Note(
      id: id,
      createdAt: DateTime.parse(map['createdAt']),
      note: map['note'] ?? '',
    );
  }

  // Firestore'a gönderilecek veri (id gönderilmez, docId Firestore tarafından tutulur)
  Map<String, dynamic> toMap() {
    return {
      'createdAt': createdAt.toIso8601String(),
      'note': note,
    };
  }
}
