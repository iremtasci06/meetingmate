import 'dart:io';
import 'package:Notlarim/models/audio_model.dart';
import 'package:Notlarim/services/audio_service.dart';
import 'package:flutter/material.dart';

class AudioViewModel extends ChangeNotifier {
  final AudioService _audioService = AudioService();

  Future<String?> saveAudio(BuildContext context,String id,AudioNote note, List<File> imageFiles) async {
    if (note.title.trim().isEmpty || note.notes.trim().isEmpty) {
      return 'Lütfen boş alanları doldurunuz';
    }

    try {
      await _audioService.saveAudio(id,note, imageFiles,);
      return null; // Başarılı
    } catch (e) {
      return 'Kaydetme sırasında hata: $e';
    }
  }

}
