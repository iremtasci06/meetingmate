import 'package:Notlarim/services/audio_service.dart';
import 'package:flutter/cupertino.dart';

class DeleteImageViewModel extends ChangeNotifier{
  AudioService audioService = AudioService();

  Future<void> deleteNoteById(String id,String imageUrl) async {
    await audioService.deleteNoteById(id,imageUrl);
    notifyListeners();
  }
}