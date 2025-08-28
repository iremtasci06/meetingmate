import 'package:flutter/material.dart';
import 'package:meetingmate/View/Notes/widget/todolist_item_widget.dart';
import 'package:meetingmate/models/notes_model.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/fonts.dart';
import 'package:meetingmate/viewmodels/noteviewmodel/add_chooise_note_viewmodel.dart';
import 'package:meetingmate/viewmodels/settingsviewmodel.dart';
import 'package:provider/provider.dart';

class AddNotePage extends StatefulWidget {
  final DateTime time;
  const AddNotePage({super.key, required this.time});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final _newtodocontroller = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<NoteViewModel>(context, listen: false)
            .fetchNotes(widget.time));
  }

  @override
  void dispose() {
    _newtodocontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsManager>();
    final isDark = settings.themeMode == ThemeMode.dark;
    final fVM= context.watch<NoteViewModel>().chooiseNotes;
    return Scaffold(
      appBar: CustomAppBar(title: 'Yeni Görev Ekle'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            const SizedBox(height: 20),

            // 🔹 Görev ekleme alanı card içinde
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _newtodocontroller,
                      style: TextStyle(
                          color: isDark
                              ? AppColors.secondwhite
                              : Colors.black,
                          fontSize: 20),
                      decoration: InputDecoration(
                        hintText: "Görev giriniz...",
                        hintStyle: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600]),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                      ),
                      onSubmitted: (_) => _saveNote(context),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle, color: AppColors.mor1, size: 32),
                    onPressed: () => _saveNote(context),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // 🔹 Divider + başlık
            Row(
              children: [
                Expanded(child: Divider(thickness: 1, color: Colors.grey.shade400)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    "Eklenen Görevler",
                    style: AppFonts.Firstfont(
                      color: isDark ? AppColors.mor1 : AppColors.darkpink,
                      fontSize: 18,
                      fontWeight: FontWeight.w400
                    ),
                  ),
                ),
                Expanded(child: Divider(thickness: 1, color: Colors.grey.shade400)),
              ],
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //Icon(Icons.task_alt, color: Colors.white, size: 22),
                SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: AppColors.mor1,
                  radius: 15,
                  child: Text('${fVM.length}',style: AppFonts.Firstfont(
                    color: AppColors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),),
                ),
                Text(
                  " Görev var",
                  style: AppFonts.Firstfont(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            // 🔹 Liste
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: TodolistItemWidget(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveNote(BuildContext context) async {
    final noteVM = Provider.of<NoteViewModel>(context, listen: false);
    final text = _newtodocontroller.text.trim();
    if (text.isEmpty) return;

    final newNote = Note(
      id: '',
      createdAt: widget.time,
      note: text,
    );

    await noteVM.saveNote(newNote);
    _newtodocontroller.clear();
  }
}
