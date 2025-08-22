import 'package:flutter/cupertino.dart';
import 'package:meetingmate/services/audio_service.dart';

class DeleteImageViewModel extends ChangeNotifier{
  AudioService audioService = AudioService();

  Future<void> deleteNoteById(String id,String imageUrl) async {
    await audioService.deleteNoteById(id,imageUrl);
    notifyListeners();
  }
}