import 'package:flutter/cupertino.dart';
import 'package:meetingmate/models/audio_model.dart';
import 'package:meetingmate/models/notes_model.dart';
import 'package:meetingmate/services/note_service.dart';

class NoteViewModel extends ChangeNotifier{
  final NoteServicee _noteService =NoteServicee();
  Future<String?> saveNote(Note note) async {
    if (note.note.trim().isEmpty) {
      return 'Boş not kaydedemezsiniz';
    } else {
      await _noteService.saveNote(note);
      notifyListeners();
      return null;
    }
  }
  List<Note> _chooiseNotes = [];
  List<Note> get chooiseNotes => _chooiseNotes;
  Future<void> fetchNotes(DateTime time) async {
    await _noteService.fetchChooiseNotes(time);
    _chooiseNotes = _noteService.chooiseNotes;
    notifyListeners();
  }
  Future<void> clearNotes() async{
     _chooiseNotes = [];
    notifyListeners();
  }
}