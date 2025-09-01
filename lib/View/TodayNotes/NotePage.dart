import 'dart:io';
import 'package:Notlarim/View/TodayNotes/BottomBar/bottomBar.dart';
import 'package:Notlarim/View/TodayNotes/BottomBar/bottombar_pickerdialog.dart';
import 'package:Notlarim/View/TodayNotes/ImagePreviewPage.dart';
import 'package:Notlarim/View/TodayNotes/Kaydet.dart';
import 'package:Notlarim/View/TodayNotes/createPDF.dart';
import 'package:Notlarim/models/audio_model.dart';
import 'package:Notlarim/utils/appBar.dart';
import 'package:Notlarim/utils/color.dart';
import 'package:Notlarim/viewmodels/all.providers.dart';
import 'package:Notlarim/viewmodels/audioviewmodel/speechviewmodel.dart';
import 'package:Notlarim/viewmodels/mediaviewmodel.dart';
import 'package:Notlarim/viewmodels/settingsviewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
// mvm.removeAll(widget.id);
class RegaudioPage extends StatefulWidget {
  final String id;
  const RegaudioPage(this.id,{super.key});
  @override
  State<RegaudioPage> createState() => _RegaudioPageState();
}

class _RegaudioPageState extends State<RegaudioPage> {
  TextEditingController _titleController = TextEditingController();
  TextEditingController _contentController = TextEditingController();
  List<String> SelectedImages=[];
  List<File> mediaImages = [];

  void initState() {
    super.initState();
    Future.microtask(() {
      final vm = context.read<SpeechViewModel>();
      vm.fetchAudioNoteById(widget.id).then((_) {
        final note = vm.audioNote;
        if (note != null) {
          _titleController.text = note.title;
          _contentController.text = note.notes;

          // URL’leri direkt MediaViewModel’e gönder
          context.read<MediaViewModel>().setUrls(widget.id, note.imageUrls);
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
    final mvm= context.watch<MediaViewModel>();
    mediaImages = context.watch<MediaViewModel>().getImages(widget.id);
    final images = mvm.getAllImages(widget.id);
    final sayac = images.length;
    final settings = context.watch<SettingsManager>();
    final isDark = settings.themeMode == ThemeMode.dark;
    final speechVM = context.watch<SpeechViewModel>();
    final selectedcolor = context.watch<BottomBarProvider>().selectedtextColor;
    final selectedtitlecolor = context.watch<BottomBarProvider>().selectedtitleColor;
    final String selectedfont = context.watch<BottomBarProvider>().selectedFont;
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Not Oluştur',
        actions: [
          IconButton(
            icon: Icon(Icons.save,color: AppColors.secondwhite,),
            onPressed: () async{
              final note = AudioNote(
                id: widget.id,
                title: _titleController.text,
                notes: _contentController.text,
                imageUrls: SelectedImages.toList(),
              );

              Kaydet(context, widget.id, note, mediaImages);
            },
          ),
          IconButton(
            icon: Icon(Icons.picture_as_pdf, color: AppColors.secondwhite),
            onPressed: (images.isNotEmpty || SelectedImages.isNotEmpty)
                ? () {
              final note = AudioNote(
                id: widget.id,
                title: _titleController.text,
                notes: _contentController.text,
                imageUrls: SelectedImages.toList(),
              );
              createPdf(context, note, images);
            }
                : null, // veriler yoksa pasif
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Başlık
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[850] : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color:isDark ? Colors.white.withOpacity(0.4) :Colors.black.withOpacity(0.5),
                    blurRadius: 8,
                    offset: Offset(2, 2),
                  )
                ],
              ),
              child: TextField(
                controller: _titleController,
                textAlign: TextAlign.center,
                style: GoogleFonts.getFont(selectedfont, fontSize: 20, color: selectedtitlecolor),
                decoration: InputDecoration(
                  hintText: "Başlık",
                  hintStyle: TextStyle(color: Colors.grey[500]),
                  border: InputBorder.none,
                  suffixIcon: IconButton(
                    icon: Icon(Icons.palette, color: AppColors.darkyellow),
                    onPressed: () {
                      PaletteActitle(context);
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Not alanı
            Expanded(
              child:  Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[850] : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: isDark ? Colors.white.withOpacity(0.4): Colors.black.withOpacity(0.5),
                      blurRadius: 10,
                      offset: Offset(2, 2),
                    )
                  ],
                ),
                height: 300,
                child: TextField(
                  controller: _contentController,
                  maxLines: null,
                  expands: true,
                  style: GoogleFonts.getFont(selectedfont, fontSize: 18, color: selectedcolor),
                  decoration: InputDecoration(
                    hintText: 'Notlarınızı buraya yazın...',
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 100,
              child: images.isNotEmpty
                  ? ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: images.length,
                itemBuilder: (_, index) {
                  final img = images[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ImagePreviewPage(
                            image: img,
                            noteId: widget.id,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: buildImage(img),
                      ),
                    ),
                  );
                },
              )
                  : Center(
                child: Text(
                  'Henüz Resim Yok',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),
            SizedBox(height: 20),
            // Alt araç çubuğu
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: [
                      BoxShadow(
                        color: isDark? Colors.white.withOpacity(0.5):Colors.black.withOpacity(0.5),
                        blurRadius: 10,
                        offset: Offset(2, 2),
                      )
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 28,
                    backgroundColor: isDark ? AppColors.darkyellow : AppColors.darkyellow,
                    child: IconButton(
                      icon: Icon(
                        Icons.mic,
                        color: speechVM.isListening ? AppColors.neongreen : Colors.white,
                        size: 28,
                      ),
                      onPressed: () => speechVM.listen(contentController: _contentController),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar:  CustomBottomBar(widget.id,sayac),
    );
  }

}

Widget buildImage(dynamic image) {
  if (image is File) {
    return Image.file(
      image,
      fit: BoxFit.cover,
      width: 70,
      height: 70,
    );
  } else if (image is String) {
    // Eğer URL
    if (image.startsWith('http')) {
      return Image.network(
        image,
        fit: BoxFit.cover,
        width: 70,
        height: 70,
      );
    } else {
      // Yerel dosya yolu string olarak gelmişse
      return Image.file(
        File(image),
        fit: BoxFit.cover,
        width: 70,
        height: 70,
      );
    }
  }
  return SizedBox.shrink(); // Geçersiz veri geldiğinde boş göster
}