
import 'package:flutter/cupertino.dart';
import 'package:meetingmate/models/notes_model.dart';
import 'package:meetingmate/services/note_service.dart';

class PastNoteViewModel extends ChangeNotifier{

  final NoteServicee _noteService = NoteServicee();
  List<Note> _pastNotes = [];
  List<Note> get pastNotes => _pastNotes;
  Future<void> fetchPastNotes() async {

    await _noteService.fetchPastNotes();
    _pastNotes= _noteService.pastNotes;
    notifyListeners();
  }
  Future<void> clearNotes() async{
    _pastNotes = [];
    notifyListeners();
  }
}