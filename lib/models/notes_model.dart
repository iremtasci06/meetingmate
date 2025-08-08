class Note {
  final DateTime createdAt;
  final String note;

  Note({
    required this.createdAt,
    required this.note,
  });

  // Firestore'dan dönen Map'ten Note objesi oluşturma
  // Burada documentId'yi parametre olarak alıyoruz çünkü Firestore doküman ID map içinde yok
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      createdAt: DateTime.parse(map['createdAt']),
      note: map['note'] ?? '',
    );
  }

  // Note objesini Firestore'a yollanacak Map'e çevirme
  Map<String, dynamic> toMap() {
    return {
      'createdAt': createdAt.toIso8601String(),
      'note': note,

    };
  }
}
