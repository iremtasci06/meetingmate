import 'package:Notlarim/utils/color.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AudioNote {
  final String id;
  final String title;
  final String notes;
  final List<String> imageUrls;
  final String font;
  final int textcolor;
  final int titlecolor;

  AudioNote({
    required this.id,
    required this.title,
    required this.notes,
    required this.imageUrls,
    required this.font,
    required this.textcolor,
    required this.titlecolor,
  });

  // Firebase'e kaydetmek için Map'e dönüştür
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'notes': notes,
      'imageUrls': imageUrls,
      'font' : font,
      'textcolor' : textcolor,
      'titlecolor' : titlecolor,
    };
  }

  // Firebase’den veri çekmek için factory
  factory AudioNote.fromMap(Map<String, dynamic> map, String id) {
    return AudioNote(
      id: id,
      title: map['title'] ?? '',
      notes: map['notes'] ?? '',
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      font: map['font'] ?? 'Roboto',
      textcolor: map['textcolor'] ?? 0xFF000000,
      titlecolor: map['titlecolor']  ?? 0xFF000000,
    );
  }
}
