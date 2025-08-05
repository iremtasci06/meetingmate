import 'package:flutter/material.dart';
import 'package:meetingmate/services/notes_services.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:meetingmate/Details/appBar.dart';
import 'package:meetingmate/utils/color.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({Key? key}) : super(key: key);

  @override
  State<CalendarPage> createState() => _AnasayfaPageState();
}

class _AnasayfaPageState extends State<CalendarPage> {
  final NoteService _noteService = NoteService();
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  Map<DateTime, String> notes = {};

  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    Map<DateTime, String> fetchedNotes = await _noteService.getAllNotes();
    setState(() {
      notes = fetchedNotes;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: CustomAppBar(title: 'Anasayfa'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: 600),
              child: Column(
                children: [
                  TableCalendar(
                    firstDay: DateTime.utc(2020, 1, 1),
                    lastDay: DateTime.utc(2030, 12, 31),
                    focusedDay: _focusedDay,
                    selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                    eventLoader: (day) {
                      // Not varsa event listesi döner, yoksa boş liste
                      final d = DateTime(day.year, day.month, day.day);
                      return notes[d] != null ? [notes[d]!] : [];
                    },
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        _selectedDay = selectedDay;
                        _focusedDay = focusedDay;
                      });
                      _showNoteDialog(selectedDay);
                    },
                    calendarStyle: CalendarStyle(
                      markerDecoration: BoxDecoration(
                        color: AppColors.orange, // Nokta rengi
                        shape: BoxShape.circle,
                      ),
                      todayDecoration: BoxDecoration(
                        color: AppColors.darkpink,
                        shape: BoxShape.circle,
                      ),
                      selectedDecoration: BoxDecoration(
                        color: AppColors.orange,
                        shape: BoxShape.circle,
                      ),
                      defaultTextStyle: TextStyle(color: Colors.white),
                      weekendTextStyle: TextStyle(color: Colors.grey),
                    ),
                    headerStyle: HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                      titleTextStyle: TextStyle(color: Colors.white, fontSize: 18),
                      leftChevronIcon: Icon(Icons.arrow_back_ios, color: Colors.white),
                      rightChevronIcon: Icon(Icons.arrow_forward_ios, color: Colors.white),
                    ),
                    daysOfWeekStyle: DaysOfWeekStyle(
                      weekdayStyle: TextStyle(color: Colors.white),
                      weekendStyle: TextStyle(color: Colors.grey),
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (_selectedDay != null && notes[_selectedDay!] != null)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        "Not: ${notes[_selectedDay!]}",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showNoteDialog(DateTime day) {
    final normalizedDay = DateTime(day.year, day.month, day.day); // normalize et
    _noteController.text = notes[normalizedDay] ?? '';
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: Text("Not Ekle", style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: _noteController,
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Bugüne not gir...',
            hintStyle: TextStyle(color: Colors.grey),
          ),
        ),
        actions: [
          TextButton(
            child: Text("İptal", style: TextStyle(color: Colors.red)),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: Text("Kaydet", style: TextStyle(color: Colors.green)),
            onPressed: () async {
              await _noteService.saveNote(normalizedDay, _noteController.text);
              setState(() {
                notes[normalizedDay] = _noteController.text;
              });
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
