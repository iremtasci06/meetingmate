import 'dart:io';

import 'package:Notlarim/utils/appBar.dart';
import 'package:Notlarim/utils/color.dart';
import 'package:Notlarim/view/gorevler_notlar/gorev_ekle.dart';
import 'package:Notlarim/view/gorevler_notlar/widget/gorev_ogeleri.dart';
import 'package:Notlarim/viewmodels/all.providers.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/add_chooise_note_viewmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CalendarViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final noteVM = context.watch<NoteViewModel>();

    return Scaffold(
      appBar: CustomAppBar(title: 'Takvim'),
      body:  Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: 600),
              child: Column(
                  children: [
                       TableCalendar(
                           locale: 'tr_TR',
                              firstDay: DateTime.utc(2020, 1, 1),
                              lastDay: DateTime.utc(2030, 12, 31),
                              focusedDay: vm.focusedDay,
                              selectedDayPredicate: (day) => isSameDay(vm.selectedDay, day),
                              eventLoader: (day) {
                                final d = DateTime(day.year, day.month, day.day);
                                return vm.notes[d] != null ? [vm.notes[d]] : [];
                              },
                              onDaySelected: (selectedDay, focusedDay) {
                                vm.selectDay(selectedDay, focusedDay);
                                noteVM.fetchNotes(selectedDay); // seçilen günü bildir
                              },
                              calendarStyle: CalendarStyle(
                                defaultTextStyle: TextStyle(
                                  color: isDark ? Colors.white : Colors.black,
                                  fontSize: 16,
                                ),
                                weekendTextStyle: TextStyle(
                                    color: isDark ? Colors.grey[400] : Colors.grey[800],
                                    fontSize: 16
                                ),
                                todayDecoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: isDark
                                        ? [AppColors.darkpink, AppColors.lightpurple]
                                        : [AppColors.darkpink, AppColors.lightpurple],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.darkpink,
                                    width: 2,
                                  ),
                                ),
                                selectedDecoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: isDark
                                        ? [AppColors.orange, AppColors.darkyellow]
                                        : [AppColors.darkyellow, AppColors.orange],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isDark ? AppColors.orange : AppColors.darkyellow,
                                    width: 2,
                                  ),
                                ),
                                markerDecoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [AppColors.neongreen, Colors.blue],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.neongreen.withOpacity(0.6),
                                      blurRadius: 8,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                              ),
                              headerStyle: HeaderStyle(
                                formatButtonVisible: false,
                                titleCentered: true,
                                titleTextStyle: TextStyle(
                                  color: isDark ? Colors.white : Colors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                                leftChevronIcon: Icon(
                                  Icons.arrow_back_ios,
                                  color: isDark ? Colors.white : AppColors.orange,
                                  size: 18,
                                ),
                                rightChevronIcon: Icon(
                                  Icons.arrow_forward_ios,
                                  color: isDark ? Colors.white : AppColors.orange,
                                  size: 18,
                                ),
                              ),
                              daysOfWeekStyle: DaysOfWeekStyle(
                                weekdayStyle: TextStyle(
                                  color: isDark ? Colors.white : Colors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                                weekendStyle: TextStyle(
                                  color: isDark ? Colors.grey[400] : Colors.grey[800],
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                    SizedBox(height: 5,),
                    Expanded(child: Scrollbar(
                      thumbVisibility: true, // çubuğu her zaman görünür yapmak için
                      child: TodolistItemWidget(),
                    ),), // ListView.builder zaten scrollable
                  ],
                ),
              ),
            ),
          ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              Platform.isIOS
                  ? CupertinoPageRoute(
                builder: (_) => AddNotePage(time: vm.selectedDay ?? DateTime.now()),
              )
                  : MaterialPageRoute(
                builder: (_) => AddNotePage(time: vm.selectedDay ?? DateTime.now()),
              ),
            ).then((_) {
              vm.loadNotes(); // sayfa döndüğünde notları yenile
            });
          },
          backgroundColor:Color(0xffb366ff),
        child: Icon(Icons.add,color: Colors.white,),
        tooltip: "Görev Ekle",
        shape: CircleBorder(),
      ),
    );
  }
}
