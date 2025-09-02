import 'dart:io';
import 'package:Notlarim/models/audio_model.dart';
import 'package:Notlarim/services/audio_service.dart';
import 'package:Notlarim/viewmodels/mediaviewmodel.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:provider/provider.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class AudioViewModel extends ChangeNotifier {

  final AudioService _audioNoteService = AudioService();

  AudioNote? _audioNote;
  AudioNote? get audioNote => _audioNote;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  // AudioNote fetch etme fonksiyonu
  Future<void> fetchAudioNoteById(String noteId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final note = await _audioNoteService.fetchAudioNote(noteId);
      _audioNote = note;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //WEBP FORMATINA BURDA DÖNÜŞTÜRÜCEM
  Future<XFile?> convertToWebP(File file) async {
    final targetPath = file.path.replaceAll(RegExp(r'\.\w+$'), '.webp');
    final result = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      format: CompressFormat.webp,
      quality: 80,
    );
    if (result == null) return null;
    return XFile(result.path);
  }



  Future<String?> saveAudioNote(
      BuildContext context,
      String id,
      AudioNote note,
      List<File> mediaImages,

      ) async {
    try {

      EasyLoading.show(status: 'Resimler işleniyor...');

      // 🔹 Resimleri paralel olarak WebP’ye çevir
      final processedImages = await Future.wait(
        mediaImages.map((file) async {
          final fileSize = await file.length();
          if (fileSize > 5 * 1024 * 1024) return null; // 5MB üstü atla
          final webpFile = await convertToWebP(file);
          return webpFile != null ? File(webpFile.path) : null;
        }),
      ).then((list) => list.whereType<File>().toList());


      EasyLoading.show(status: 'not kaydediliyor...');



      final savedNote = await _audioNoteService.saveAudio(
          id, note, processedImages);
      if (savedNote != null) {
        // URL’leri MediaViewModel’e bas
        EasyLoading.showToast('Not kaydedildi');
        context.read<MediaViewModel>().setUrls(id, savedNote.imageUrls);

        // File listesini temizle
        context.read<MediaViewModel>().removeAll(id);

        notifyListeners();
      }
      EasyLoading.dismiss();
      return null;
    }catch(hata){
      EasyLoading.dismiss();
      return hata.toString();
    }


  }

}
