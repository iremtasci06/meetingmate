
import 'package:flutter/cupertino.dart';
import 'package:meetingmate/services/note_service.dart';

class DeleteNoteViewModel extends ChangeNotifier{
  final NoteServicee _noteServicee = NoteServicee();
  Future<void> deleteNoteById(String id) async {
    await _noteServicee.deleteNoteById(id);
    notifyListeners();
  }
}