import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottomBar.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_pickerdialog.dart';
import 'package:meetingmate/View/TodayNotes/ImagePreviewPage.dart';
import 'package:meetingmate/View/TodayNotes/Kaydet.dart';
import 'package:meetingmate/View/TodayNotes/createPDF.dart';
import 'package:meetingmate/models/audio_model.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:meetingmate/viewmodels/audioviewmodel/speechviewmodel.dart';
import 'package:meetingmate/viewmodels/mediaviewmodel.dart';
import 'package:meetingmate/viewmodels/settingsviewmodel.dart';
import 'package:provider/provider.dart';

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
/*
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final vm = context.read<SpeechViewModel>();
      vm.fetchAudioNoteById(widget.id).then((_) {
        final note = vm.audioNote;
        if (note != null) {

          _titleController.text = note.title;
          _contentController.text = note.notes;
          SelectedImages = note.imageUrls;
        }
      });
    });
  }*/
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
   // mvm.images = [...mediaImages,...SelectedImages].toList();
    final images = mvm.getAllImages(widget.id);
    //final sayac = mvm.images.length;
    final sayac = images.length;
    final settings = context.watch<SettingsManager>();
    final isDark = settings.themeMode == ThemeMode.dark;
    final speechVM = context.watch<SpeechViewModel>();
    final selectedcolor = context.watch<BottomBarProvider>().selectedtextColor;
    final selectedtitlecolor = context.watch<BottomBarProvider>().selectedtitleColor;
    final String selectedfont = context.watch<BottomBarProvider>().selectedFont;
    return Scaffold(
      appBar: CustomAppBar(
        title: 'MeetingMate Speech',
        actions: [
          IconButton(
            icon: Icon(Icons.save,color: AppColors.secondwhite,),
            onPressed: () {
              final note = AudioNote(
                id: widget.id,
                title: _titleController.text,
                notes: _contentController.text,
                imageUrls: SelectedImages.toList(),
              );

              Kaydet(context, widget.id, note, mediaImages);
              mediaImages.clear();
            },
          ),
          IconButton(
            icon: Icon(Icons.picture_as_pdf,color: AppColors.secondwhite,),
            onPressed: () {
              final note = AudioNote(
                id: widget.id,
                title: _titleController.text,
                notes: _contentController.text,
                imageUrls: SelectedImages.toList(),
              );
              createPdf(context, note, mediaImages);
            },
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
                decoration: BoxDecoration(
                  boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2),)],
                ),
                child: TextField(
                  controller:_titleController,
                  decoration: InputDecoration(
                    hintText: 'Başlık',
                    filled: true,
                    fillColor: isDark ?  Colors.white12:Colors.white38,
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.palette,color: AppColors.darkyellow,),
                      onPressed: () {
                        PaletteActitle(context);
                      },
                    ),
                  ),
                  style: GoogleFonts.getFont(
                      selectedfont, fontSize: 20, color: selectedtitlecolor),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              // Not alanı
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 10,
                        offset: Offset(0, 2), // gölgenin yönü
                      ),
                    ],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: _contentController,
                    maxLines: null,
                    expands: true,
                    style: GoogleFonts.getFont(
                        selectedfont, fontSize: 20, color: selectedcolor),
                    decoration: InputDecoration(
                        hintText: 'Notlarınızı Buraya Yazın...',
                        border: InputBorder.none,
                        filled: true,
                        fillColor: isDark ? Colors.grey[800] : Color(0xFFFFFFFF)
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(height: 10,),
              SizedBox(
                height: 90,
                //child: mvm.images.isNotEmpty
                child:images.isNotEmpty
                    ? ListView(
                  scrollDirection: Axis.horizontal,
                  //children: mvm.images.map((img)=> Padding(
                  children: images.map((img)=> Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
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
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: buildImage(img),
                      ),
                    ),
                  )).toList(),
                )
                    : Text('Henüz Resim Yok'),
              ),
              // Alt araç çubuğu
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CircleAvatar(
                    backgroundColor: isDark ? AppColors.darkyellow : AppColors.black,
                    child: IconButton(
                      icon: Icon(
                        Icons.mic,
                        color: speechVM.isListening
                            ? AppColors.neongreen
                            : AppColors.secondwhite,
                      ),
                      onPressed: () => speechVM.listen(contentController: _contentController),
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
