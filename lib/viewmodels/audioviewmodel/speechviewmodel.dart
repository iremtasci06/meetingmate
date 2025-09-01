import 'dart:io';

import 'package:Notlarim/models/audio_model.dart';
import 'package:Notlarim/services/audio_service.dart';
import 'package:Notlarim/viewmodels/mediaviewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class SpeechViewModel extends ChangeNotifier {
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;
  bool get isListening => _isListening;

  // Artık controller'lar dışarıdan verilecek
  Future<void> listen({
    required TextEditingController contentController,
  }) async {
    if (!_isListening) {
      bool available = await _speech.initialize(
        onStatus: (val) {
          if (val == 'done' || val == 'notListening') {
            _isListening = false;
            notifyListeners();
          } else if (val == 'listening') {
            _isListening = true;
            notifyListeners();
          }
        },
        onError: (val) => print('Speech error: $val'),
      );

      if (available) {
        _isListening = true;
        notifyListeners();

        String currentText = contentController.text;

        _speech.listen(
          onResult: (val) {
            String newWords = val.recognizedWords;

            if (!newWords.startsWith(currentText)) {
              contentController.text = "$currentText $newWords";
            } else {
              contentController.text = newWords;
            }

            contentController.selection = TextSelection.fromPosition(
              TextPosition(offset: contentController.text.length),
            );
          },
          listenMode: stt.ListenMode.dictation,
        );
      }
    } else {
      _isListening = false;
      notifyListeners();
      _speech.stop();
    }
  }

  final AudioService _audioNoteService = AudioService();

  AudioNote? _audioNote;
  AudioNote? get audioNote => _audioNote;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  // AudioNote fetch etme fonksiyonu
  Future<void> fetchAudioNoteById(String noteId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final note = await _audioNoteService.fetchAudioNote(noteId);
      _audioNote = note;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  Future<String?> saveAudioNote(
      BuildContext context,
      String id,
      AudioNote note,
      List<File> mediaImages,

      ) async {
    try {
      final savedNote = await _audioNoteService.saveAudio(
          id, note, mediaImages);
      if (savedNote != null) {
        // URL’leri MediaViewModel’e bas
        context.read<MediaViewModel>().setUrls(id, savedNote.imageUrls);

        // File listesini temizle
        context.read<MediaViewModel>().removeAll(id);

        notifyListeners();
      }
      return null;
    }catch(hata){
      return hata.toString();
    }


  }
}
