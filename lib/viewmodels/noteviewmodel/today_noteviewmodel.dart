
import 'package:flutter/cupertino.dart';
import 'package:meetingmate/models/notes_model.dart';
import 'package:meetingmate/services/note_service.dart';

class TodayNoteViewModel extends ChangeNotifier{
  final NoteServicee _noteServicee = NoteServicee();
  List<Note> _todayNotes = [];
  List<Note> get todayNotes => _todayNotes;
  Future<void> fetchTodayNotes() async {
    await _noteServicee.fetchTodayNotes();
    _todayNotes = _noteServicee.todayNotes;
    notifyListeners();
  }
  Future<void> clearNotes() async{
    _todayNotes = [];
    notifyListeners();
  }
}