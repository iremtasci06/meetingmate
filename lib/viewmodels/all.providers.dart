
import 'package:Notlarim/services/note_service.dart';
import 'package:Notlarim/utils/color.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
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

  BottomBarProvider() {
    _loadPreferences();
  }

  void changeTextColor(Color color) {
    _selectedtextColor = color;
    _saveColor('textColor', color);
    notifyListeners();
  }

  void changeTitleColor(Color color) {
    _selectedtitleColor = color;
    _saveColor('titleColor', color);
    notifyListeners();
  }

  void changeFont(String fontName) {
    _selectedFont = fontName;
    _saveString('font', fontName);
    notifyListeners();
  }

  // SharedPreferences işlemleri
  Future<void> _saveColor(String key, Color color) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(key, color.value);
  }

  Future<void> _saveString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final textColorValue = prefs.getInt('textColor');
    final titleColorValue = prefs.getInt('titleColor');
    final fontValue = prefs.getString('font');

    if (textColorValue != null) _selectedtextColor = Color(textColorValue);
    if (titleColorValue != null) _selectedtitleColor = Color(titleColorValue);
    if (fontValue != null) _selectedFont = fontValue;

    notifyListeners();
  }
  String _selectedFilter = 'Son 1 Hafta';

  String get selectedFilter => _selectedFilter;

  set selectedFilter(String value) {
    _selectedFilter = value;
    notifyListeners(); // değişiklik olduğunda UI yeniden çizilsin
  }
}