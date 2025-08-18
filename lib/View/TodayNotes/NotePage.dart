import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottomBar.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_image/bottombar_media.dart';
import 'package:meetingmate/View/TodayNotes/ImagePreviewPage.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:meetingmate/viewmodels/audioviewmodel/speechviewmodel.dart';
import 'package:provider/provider.dart';

class RegaudioPage extends StatefulWidget {
  final String id;
  const RegaudioPage(this.id,{super.key});

  @override
  State<RegaudioPage> createState() => _RegaudioPageState();
}

class _RegaudioPageState extends State<RegaudioPage> {
  List<String> images = [];
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final vm = context.read<SpeechViewModel>();
      vm.fetchAudioNoteById(widget.id).then((_) {
        final note = vm.audioNote;
        if (note != null) {
          vm.titleController.text = note.title;
          vm.contentController.text = note.notes;
          images = note.imageUrls;
        }
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final speechVM = context.watch<SpeechViewModel>();
    final selectedImages = context.watch<MediaService>().getImages(widget.id);
    final Color selectedcolor = context
        .watch<BottomBarProvider>()
        .selectedtextColor;
    final String selectedfont = context
        .watch<BottomBarProvider>()
        .selectedFont;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: CustomAppBar(title: 'MeetingMate Speech'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Başlık
            TextField(
              controller:speechVM.titleController,
              decoration: InputDecoration(
                hintText: 'Başlık',
                filled: true,
                fillColor: Colors.white12,
              ),
              style: GoogleFonts.getFont(
                  selectedfont, fontSize: 20, color: selectedcolor),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            // Not alanı
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade800,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: speechVM.contentController,
                  maxLines: null,
                  expands: true,
                  style: GoogleFonts.getFont(
                      selectedfont, fontSize: 20, color: selectedcolor),
                  decoration: InputDecoration(
                    hintText: 'Notlarınızı Buraya Yazın...',
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 90,
              child: (selectedImages.isNotEmpty || images.isNotEmpty)
                  ? ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  // Telefon galerisi veya kameradan eklenen resimler
                  ...selectedImages.map((img) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ImagePreviewPage(
                              imageFile: File(img.path),
                              index: selectedImages.indexOf(img),
                              noteId: widget.id,
                            ),
                          ),
                        );
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          File(img.path),
                          fit: BoxFit.cover,
                          width: 70,
                          height: 70,
                        ),
                      ),
                    ),
                  )),

                  // Firestore’daki URL’lerden gelen resimler
                  ...images.map((imageUrls) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ImagePreviewPage(
                              imageUrl: imageUrls, // URL ile gönder
                              index: images.indexOf(imageUrls),
                              noteId: widget.id,
                            ),
                          ),
                        );
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          imageUrls,
                          fit: BoxFit.cover,
                          width: 70,
                          height: 70,
                        ),
                      ),
                    ),
                  )),
                ],
              )
                  : const Center(child: Text("Henüz resim yok")),
            ),

            SizedBox(height: 10,),

            // Alt araç çubuğu
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CircleAvatar(
                  child: IconButton(
                    icon: Icon(
                      Icons.mic,
                      color: speechVM.isListening
                          ? AppColors.neongreen
                          : AppColors.secondwhite,
                    ),
                    onPressed: () => speechVM.listen(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar:  CustomBottomBar(widget.id,speechVM.titleController,speechVM.contentController,selectedImages),
    );
  }

}


