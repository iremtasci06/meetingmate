
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meetingmate/services/notes_services.dart';

final textProvider = Provider<String>((ref)=> 'Aşağıdaki İşlemlerden Birini Seçin');


class PasswordVisibilityProvider extends ChangeNotifier {
  bool _isObscure = true;

  bool get isObscure => _isObscure;

  void toggleVisibility() {
    _isObscure = !_isObscure;
    notifyListeners();
  }
}
class CalendarViewModel extends ChangeNotifier {
  final NoteService _noteService = NoteService();

  DateTime focusedDay = DateTime.now();
  DateTime? selectedDay;
  Map<DateTime, String> notes = {};

  CalendarViewModel() {
    loadNotes();
  }

  Future<void> loadNotes() async {
    notes = await _noteService.getAllNotes();
    notifyListeners();
  }

  void selectDay(DateTime selected, DateTime focused) {
    selectedDay = selected;
    focusedDay = focused;
    notifyListeners();
  }
}