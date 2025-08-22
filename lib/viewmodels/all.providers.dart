
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meetingmate/services/note_service.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/fonts.dart';


class PasswordVisibilityProvider extends ChangeNotifier {
  bool _isObscure = true;

  bool get isObscure => _isObscure;

  void toggleVisibility() {
    _isObscure = !_isObscure;
    notifyListeners();
  }
}
class CalendarViewModel extends ChangeNotifier {
  final NoteServicee _noteServicee = NoteServicee();

  DateTime focusedDay = DateTime.now();
  DateTime? selectedDay;
  Map<DateTime, String> notes = {};

  CalendarViewModel() {
    loadNotes();
  }

  Future<void> loadNotes() async {
    notes = await _noteServicee.getAllNotes();
    notifyListeners();
  }

  void selectDay(DateTime selected, DateTime focused) {
    // Normalize ederek saat bilgisini sıfırla
    selectedDay = DateTime(selected.year, selected.month, selected.day);
    focusedDay = focused;
    notifyListeners();
  }
}
class BottomBarProvider extends ChangeNotifier {
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;
  void changeIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  Color _selectedtextColor= AppColors.darkyellow;
  Color get selectedtextColor => _selectedtextColor;
  void changeTextColor(Color color) {
    _selectedtextColor = color;
    notifyListeners();
  }

  Color _selectedtitleColor= AppColors.darkyellow;
  Color get selectedtitleColor => _selectedtitleColor;
  void changeTitleColor(Color color) {
    _selectedtitleColor = color;
    notifyListeners();
  }

  String _selectedFont = 'Roboto';
  String get selectedFont => _selectedFont;

  void changeFont(String fontName) {
    _selectedFont = fontName;
    notifyListeners();
  }

}
