import 'package:flutter/material.dart';
import 'package:meetingmate/services/audio_service.dart';
import 'package:meetingmate/models/audio_model.dart';

class FetchAudioViewModel extends ChangeNotifier {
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
}
