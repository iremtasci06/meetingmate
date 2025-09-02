import 'package:Notlarim/utils/color.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AudioNote {
  final String id;
  final String title;
  final String notes;
  final List<String> imageUrls;

  AudioNote({
    required this.id,
    required this.title,
    required this.notes,
    required this.imageUrls,

  });

  // Firebase'e kaydetmek için Map'e dönüştür
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'notes': notes,
      'imageUrls': imageUrls,

    };
  }

  // Firebase’den veri çekmek için factory
  factory AudioNote.fromMap(Map<String, dynamic> map, String id) {
    return AudioNote(
      id: id,
      title: map['title'] ?? '',
      notes: map['gorevler_notlar'] ?? '',
      imageUrls: List<String>.from(map['imageUrls'] ?? []),

    );
  }
}
