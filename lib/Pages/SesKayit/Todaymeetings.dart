
import 'package:flutter/material.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/Pages/SesKayit/RegAudio.dart';
import 'package:meetingmate/services/notes_services.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:provider/provider.dart';

class TodaymeetingsPage extends StatefulWidget {
  const TodaymeetingsPage({super.key});

  @override
  State<TodaymeetingsPage> createState() => _TodaymeetingsPageState();
}

class _TodaymeetingsPageState extends State<TodaymeetingsPage> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<NoteService>(context, listen: false).fetchTodayNotes()
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: CustomAppBar(title: 'Today Notes'),
      body: Consumer<NoteService>(
        builder: (context, noteservice, child) {
          final notes = noteservice.todayNotes;

          if (notes.isEmpty) {
            return Center(
              child: Text(
                "Bugün not yok",
                style: TextStyle(color: AppColors.secondwhite),
              ),
            );
          }


          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];
              final date = note.createdAt;
              final formattedDate =
                  "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
              final noteId = notes[index].id;
              print("ID: ${notes[index].id}");
              return Dismissible(
                key: Key(note.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (direction) async {
                  final noteToDelete = notes[index];

                  // UI’dan hemen kaldır
                  setState(() {
                    notes.removeAt(index);
                  });

                  // Servisten sil
                  await context.read<NoteService>().deleteNoteById(note.id);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Not silindi")),
                  );
                },

              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  color: AppColors.grey0,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Icon(Icons.note_alt_outlined, color: Colors.white),
                    title: Text(
                      formattedDate,
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    subtitle: Text(
                      note.note ?? '',
                      style: TextStyle(color: AppColors.darkpink),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, color: Colors.white),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const RegaudioPage()),
                      );
                    },
                  ),
                ),
              ),
              );
            },
          );
        },
      ),
    );
  }

}
