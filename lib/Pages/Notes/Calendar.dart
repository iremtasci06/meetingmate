import 'package:flutter/material.dart';
import 'package:meetingmate/Pages/Notes/addnotepage.dart';
import 'package:meetingmate/all.providers.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:provider/provider.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CalendarViewModel>();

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
                    focusedDay: vm.focusedDay,
                    selectedDayPredicate: (day) => isSameDay(vm.selectedDay, day),
                    eventLoader: (day) {
                      final d = DateTime(day.year, day.month, day.day);
                      return vm.notes[d] != null ? [vm.notes[d]!] : [];
                    },
                    onDaySelected: (selectedDay, focusedDay) {
                      vm.selectDay(selectedDay, focusedDay);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddNotePage(
                            time: DateTime(
                              selectedDay.year,
                              selectedDay.month,
                              selectedDay.day,
                            ),
                          ),
                        ),
                      );
                    },
                    calendarStyle: CalendarStyle(
                      markerDecoration: BoxDecoration(
                        color: AppColors.neongreen,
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
                  if (vm.selectedDay != null && vm.notes[vm.selectedDay!] != null)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        "Not: ${vm.notes[vm.selectedDay!]}",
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
}
