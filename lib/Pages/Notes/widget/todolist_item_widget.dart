import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:meetingmate/Pages/SesKayit/RegAudio.dart';
import 'package:meetingmate/services/notes_services.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/fonts.dart';
import 'package:provider/provider.dart';

class TodolistItemWidget extends StatelessWidget {
  const TodolistItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NoteService>(
      builder: (context, noteservice, child) {
        final notes = noteservice.chooiseNotes;

        if (notes.isEmpty) {
          return Center(
            child: Text(
              "Bu tarihe ait not yok",
              style: AppFonts.Firstfont(color: AppColors.secondwhite),
            ),
          );
        }

        final noteList = noteservice.chooiseNotes;

        return ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: noteList.length,
          itemBuilder: (context, index) {
            final date = noteList[index].createdAt;
            final note = noteList[index].note;
            final formattedDate =
                "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
            //toIso8601String
            return Dismissible(
              key: Key(noteList[index].id),
              direction: DismissDirection.endToStart, // Sağdan sola kaydırma

              background: Container(
                color: Colors.red,
                alignment: Alignment.centerRight,
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Icon(Icons.delete, color: Colors.white),
              ),

              onDismissed: (direction) async {
                await context.read<NoteService>().deleteNoteById(noteList[index].id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Not silindi")),
                );
              },

              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 5),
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
                      note ?? '',
                      style: TextStyle(color: AppColors.neongreen),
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
    );

  }
}
