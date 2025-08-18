import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meetingmate/View/SesKayit/ImagePreviewPage.dart';
import 'package:meetingmate/utils/BottomBar/bottombar_image/bottombar_media.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/BottomBar/bottomBar.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:meetingmate/viewmodels/audioviewmodel/fetchnoteviewmodel.dart';
import 'package:provider/provider.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
class RegaudioPage extends StatefulWidget {
  final String id;
  const RegaudioPage(this.id,{super.key});

  @override
  State<RegaudioPage> createState() => _RegaudioPageState();
}

class _RegaudioPageState extends State<RegaudioPage> {

  late stt.SpeechToText _speech;
  bool _isListening = false;
   TextEditingController _titleController = TextEditingController();
   TextEditingController _contentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    Future.microtask(() {
      final vm = context.read<FetchAudioViewModel>();
      vm.fetchAudioNoteById(widget.id).then((_) {
        final note = vm.audioNote;
        if (note != null) {
          _titleController.text = note.title;
          _contentController.text = note.notes;

        }
      });
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedImages = context.watch<MediaService>().selectedImages;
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
              controller: _titleController,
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
                  controller: _contentController,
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
              child: selectedImages.isNotEmpty
                  ? ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: selectedImages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ImagePreviewPage(
                              imageFile: File(selectedImages[index].path),
                              index: index,
                            ),
                          ),
                        );
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file( File(selectedImages[index].path), fit: BoxFit.cover, width: 70, height: 70, ), ),
                    ),
                  );
                },
              )
                  : const Center(child: Text("Henüz resim seçilmedi")),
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
                      color: _isListening
                          ? AppColors.neongreen
                          : AppColors.secondwhite,
                    ),
                    onPressed: _listen,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar:  CustomBottomBar(widget.id,_titleController,_contentController,selectedImages),
    );
  }

  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize(
        onStatus: (val) {
          print('onStatus: $val');

          // Konuşma durumu kontrolü
          if (val == 'done' || val == 'notListening') {
            setState(() => _isListening = false); // Mikrofon rengi değişir
          } else if (val == 'listening') {
            setState(() => _isListening = true);
          }
        },
        onError: (val) => print('onError: $val'),
      );

      if (available) {
        setState(() => _isListening = true);

        String currentText = _contentController.text;

        _speech.listen(
          onResult: (val) {
            String newWords = val.recognizedWords;

            // Eğer yeni metin önceki metnin bir parçası değilse ekle
            if (!newWords.startsWith(currentText)) {
              _contentController.text = currentText + " " + newWords;
            } else {
              _contentController.text = newWords;
            }
          },
          listenMode: stt.ListenMode.dictation,
        );
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }

}


