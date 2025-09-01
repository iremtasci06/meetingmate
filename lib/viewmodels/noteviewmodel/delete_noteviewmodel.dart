
import 'package:Notlarim/services/note_service.dart';
import 'package:flutter/cupertino.dart';


class DeleteNoteViewModel extends ChangeNotifier{
  final NoteServicee _noteServicee = NoteServicee();
  Future<void> deleteNoteById(String id) async {
    await _noteServicee.deleteNoteById(id);
    notifyListeners();
  }
}