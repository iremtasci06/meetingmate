import 'package:flutter/material.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/View/History/NotePage.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/viewmodels/noteviewmodel/delete_noteviewmodel.dart';
import 'package:meetingmate/viewmodels/noteviewmodel/past_noteviewmodel.dart';
import 'package:meetingmate/viewmodels/settingsviewmodel.dart';
import 'package:provider/provider.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<PastNoteViewModel>(context, listen: false).fetchPastNotes());
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsManager>();
    return Scaffold(
      backgroundColor: settings.theme == 'light' ? Colors.white : Colors.black,
      appBar: CustomAppBar(title: 'History Notes'),
      body: Consumer<PastNoteViewModel>(
        builder: (context, pastmodel, child) {
          final notes = pastmodel.pastNotes;

          if (notes.isEmpty) {
            return Center(
              child: Text(
                "Geçmiş not yok",
                style: TextStyle(color: AppColors.secondwhite,fontSize: 20),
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
                  await context.read<DeleteNoteViewModel>().deleteNoteById(note.id);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Not silindi")),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    color: AppColors.grey0,
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading:
                      Icon(Icons.note_alt_outlined, color: Colors.white),
                      title: Text(
                        formattedDate,
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      subtitle: Text(
                        note.note ?? '',
                        style: TextStyle(color: AppColors.neongreen),
                      ),
                      trailing:
                      Icon(Icons.arrow_forward_ios, color: Colors.white),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const NotePage()),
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
