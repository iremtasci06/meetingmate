import 'package:flutter/material.dart';
import 'dart:io';
import 'package:meetingmate/models/audio_model.dart';
import 'package:meetingmate/viewmodels/audioviewmodel/addviewmodel.dart';
import 'package:meetingmate/viewmodels/audioviewmodel/speechviewmodel.dart';
import 'package:meetingmate/viewmodels/mediaviewmodel.dart';
import 'package:provider/provider.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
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

  final audioVM = context.read<AudioViewModel>();

  List<File> processedImages = [];

  // Listeyi kopyalayarak iterasyon yapıyoruz, böylece ConcurrentModification hatası yok
  final imagesToProcess = List<File>.from(newImages);

  for (var file in imagesToProcess) {
    final fileSize = await file.length();
    if (fileSize > 5 * 1024 * 1024) {
      // 5MB'dan büyük resimleri atla
      continue;
    }
    final webpFile = await convertToWebP(file);
    if (webpFile != null) processedImages.add(File(webpFile.path));
  }

  try {
    // Firebase'e sadece yeni ve uygun dosyalar yüklenir, eski resimler zaten note.imageUrls içinde
    final String? result = await audioVM.saveAudio(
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

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result ?? "Not başarıyla kaydedildi!"),
        duration: const Duration(seconds: 2),
      ),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Kaydetme sırasında hata: $e"),
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
