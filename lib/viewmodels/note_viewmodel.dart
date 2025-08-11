import 'package:flutter/widgets.dart';
import 'package:meetingmate/models/notes_model.dart';
import 'package:meetingmate/services/notes_services.dart';

class NoteViewModel extends ChangeNotifier{

  final NoteService _noteService = NoteService();

  List<Note> list = [];

  Future<void> saveNote(Note note) async{
    await _noteService.saveNote(note);
  }
  Future<void> fetchTodayNotes() async {
    await _noteService.fetchTodayNotes();
  }
}
