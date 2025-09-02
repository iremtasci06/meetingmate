
import 'package:Notlarim/models/noteStyle.dart';
import 'package:Notlarim/services/note_service.dart';
import 'package:Notlarim/utils/color.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
/*
class BottomBarProvider extends ChangeNotifier {
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;
  void changeIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  Color _selectedtextColor = AppColors.darkyellow;
  Color get selectedtextColor => _selectedtextColor;

  Color _selectedtitleColor = AppColors.darkyellow;
  Color get selectedtitleColor => _selectedtitleColor;

  String _selectedFont = 'Roboto';
  String get selectedFont => _selectedFont;

  void changeTextColor(Color color) {
    _selectedtextColor = color;
    notifyListeners();
  }

  void changeTitleColor(Color color) {
    _selectedtitleColor = color;
    notifyListeners();
  }

  void changeFont(String fontName) {
    _selectedFont = fontName;
    notifyListeners();
  }

  String _selectedFilter = 'Son 1 Hafta';

  String get selectedFilter => _selectedFilter;

  set selectedFilter(String value) {
    _selectedFilter = value;
    notifyListeners(); // değişiklik olduğunda UI yeniden çizilsin
  }
}*/
class BottomBarProvider extends ChangeNotifier {

  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;
  void changeIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  // noteId -> NoteStyle
  final Map<String, NoteStyle> _notesStyles = {};

  NoteStyle getStyle(String noteId) {
    return _notesStyles[noteId] ?? NoteStyle(
      textColor: AppColors.darkyellow,
      titleColor: AppColors.darkyellow,
      font: 'Roboto',
    );
  }

  void setTextColor(String noteId, Color color) {
    final style = getStyle(noteId);
    _notesStyles[noteId] = NoteStyle(
      textColor: color,
      titleColor: style.titleColor,
      font: style.font,
    );
    notifyListeners();
  }

  void setTitleColor(String noteId, Color color) {
    final style = getStyle(noteId);
    _notesStyles[noteId] = NoteStyle(
      textColor: style.textColor,
      titleColor: color,
      font: style.font,
    );
    notifyListeners();
  }

  void setFont(String noteId, String fontName) {
    final style = getStyle(noteId);
    _notesStyles[noteId] = NoteStyle(
      textColor: style.textColor,
      titleColor: style.titleColor,
      font: fontName,
    );
    notifyListeners();
  }
  String _selectedFilter = 'Son 1 Hafta';

  String get selectedFilter => _selectedFilter;

  set selectedFilter(String value) {
    _selectedFilter = value;
    notifyListeners(); // değişiklik olduğunda UI yeniden çizilsin
  }
}
