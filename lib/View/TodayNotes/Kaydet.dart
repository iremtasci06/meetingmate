import 'package:Notlarim/models/audio_model.dart';
import 'package:Notlarim/viewmodels/audioviewmodel/speechviewmodel.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:provider/provider.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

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

Future<void> Kaydet(
    BuildContext context,
    String id,
    AudioNote note,
    List<File> newImages, // sadece yeni seçilenler
    ) async {

  final speechVM = context.read<SpeechViewModel>();

  if (newImages.isEmpty) {
    EasyLoading.showInfo('Önce resim eklemelisiniz!');
    return;
  }

  try {
    EasyLoading.show(status: 'Resimler işleniyor...');

    // 🔹 Resimleri paralel olarak WebP’ye çevir
    final processedImages = await Future.wait(
      newImages.map((file) async {
        final fileSize = await file.length();
        if (fileSize > 5 * 1024 * 1024) return null; // 5MB üstü atla
        final webpFile = await convertToWebP(file);
        return webpFile != null ? File(webpFile.path) : null;
      }),
    ).then((list) => list.whereType<File>().toList());

    if (processedImages.isEmpty) {
      EasyLoading.showInfo('Geçerli resim bulunamadı!');
      return;
    }

    EasyLoading.show(status: 'not kaydediliyor...');

    // 🔹 Firebase’e paralel yükleme
    final result = await speechVM.saveAudioNote(
      context,
      id,
      AudioNote(
        id: note.id,
        title: note.title,
        notes: note.notes,
        imageUrls: note.imageUrls,
      ),
      processedImages,
    );
    if(result == null){
      EasyLoading.showToast('Not kaydedildi');
    }

    EasyLoading.dismiss();

  } catch (e) {
    EasyLoading.dismiss();
  }
}

