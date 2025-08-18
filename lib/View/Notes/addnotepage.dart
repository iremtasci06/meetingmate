import 'package:flutter/material.dart';
import 'package:meetingmate/View/Notes/widget/Toolbar.dart';
import 'package:meetingmate/View/Notes/widget/todolist_item_widget.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:meetingmate/models/notes_model.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/fonts.dart';
import 'package:meetingmate/viewmodels/noteviewmodel/add_chooise_note_viewmodel.dart';
import 'package:meetingmate/viewmodels/settingsviewmodel.dart';
import 'package:provider/provider.dart';

class AddNotePage extends StatefulWidget {
  final DateTime time;
  AddNotePage({super.key,required this.time});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final _newtodocontroller = TextEditingController();
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<NoteViewModel>(context, listen: false).fetchNotes(widget.time)
    );
  }

  @override
  void dispose() {
    _newtodocontroller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsManager>();
    return Scaffold(
      backgroundColor: settings.theme == 'light' ? Colors.white : AppColors.black,
      appBar: CustomAppBar(title: 'GÖREVLER'),
      body:Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: ListView(
          children: [
            SizedBox(height: 40,),
            GorevTextField(_newtodocontroller,context),
            SizedBox(height: 40,),
            Text('Bugün eklediğiniz görevler',style: AppFonts.Firstfont(color: AppColors.secondwhite,fontSize: 20),textAlign: TextAlign.center,),
            SizedBox(height: 30,),
            const ToolbarWidget(),
            SizedBox(height: 40,),
            Container(child: TodolistItemWidget()),
          ],
        ),
      ),
    );
  }

  Widget GorevTextField(TextEditingController _newtodocontroller, BuildContext context) {
    final noteVM = Provider.of<NoteViewModel>(context,listen: false);
    return TextField(
      controller: _newtodocontroller,
      style: TextStyle(
        color: AppColors.secondwhite,
        fontSize: 15,
      ),
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.add, color: AppColors.darkpink),
        border: const OutlineInputBorder(
          borderSide: BorderSide(width: 5, color: AppColors.darkpink),
        ),
        labelText: 'Görev Ekle',
        labelStyle: TextStyle(color: AppColors.secondwhite, fontSize: 20),
      ),
      onSubmitted: (newTodo) async {
        if (newTodo.trim().isEmpty) return; // Boşsa kaydetme

        final newNote = Note(
          id: '',
          createdAt: widget.time,
          note: newTodo.trim(),
        );

        await noteVM.saveNote(newNote);

        _newtodocontroller.clear();
      },
    );
  }
}
