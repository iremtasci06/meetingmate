import 'package:flutter/material.dart';
import 'dart:io';
import 'package:meetingmate/models/audio_model.dart';
import 'package:meetingmate/viewmodels/audioviewmodel/addviewmodel.dart';
import 'package:provider/provider.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
/*
Future<void> Kaydet(
    BuildContext context,
    String id,
    AudioNote note,
    List<File> newImages, // sadece yeni seçilenler
    ) async {
  final audioVM = context.read<AudioViewModel>();

  // Yalnızca yeni seçilen resimler
  List<File> imageFiles = newImages.map((xfile) => File(xfile.path)).toList();


  try {
    final String? result = await audioVM.saveAudio(
      id,
      AudioNote(
        id: note.id,
        title: note.title,
        notes: note.notes,
        imageUrls: note.imageUrls,
      ),
      imageFiles, // Firebase'e yüklenecek sadece yeni dosyalar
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
*//*
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';

Future<void> Kaydet(
    BuildContext context,
    String id,
    AudioNote note,
    List<File> newImages, // sadece yeni seçilenler
    ) async {
  final audioVM = context.read<AudioViewModel>();

  List<File> imageFiles = [];

  for (var file in newImages) {
    // Dosya boyutunu kontrol et (5 MB = 5 * 1024 * 1024)
    if (await file.length() > 5 * 1024 * 1024) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${file.path.split('/').last} dosyası 5MB’dan büyük, yüklenmedi."),
          duration: Duration(seconds: 2),
        ),
      );
      continue; // Bu resmi atla
    }

    // WebP formatına çevir
    final bytes = await file.readAsBytes();
    final image = img.decodeImage(bytes);
    if (image != null) {
      final webpBytes = img.WebPEncoder(image, quality: 80);

      // Geçici dizine kaydet
      final tempDir = await getTemporaryDirectory();
      final webpFile = File('${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.webp');
      await webpFile.writeAsBytes(webpBytes);
      imageFiles.add(webpFile);
    }
  }

  if (imageFiles.isEmpty && newImages.isNotEmpty) {
    // Tüm resimler büyük olduğu için hiçbir şey yüklenmedi
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Tüm resimler 5MB’dan büyük, yükleme yapılmadı."),
        duration: Duration(seconds: 2),
      ),
    );
    return;
  }

  try {
    final String? result = await audioVM.saveAudio(
      id,
      AudioNote(
        id: note.id,
        title: note.title,
        notes: note.notes,
        imageUrls: note.imageUrls,
      ),
      imageFiles, // Firebase'e yüklenecek sadece uygun dosyalar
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
*//*
Future<XFile?> convertToWebP(File file) async {
  final targetPath = file.path.replaceAll(RegExp(r'\.\w+$'), '.webp');

  final result = await FlutterImageCompress.compressAndGetFile(
    file.absolute.path,
    targetPath,
    format: CompressFormat.webp,
    quality: 80,
  );

  return result;
}
Future<void> Kaydet(
    BuildContext context,
    String id,
    AudioNote note,
    List<File> newImages, // sadece yeni seçilenler
    ) async {
  final audioVM = context.read<AudioViewModel>();

  List<File> processedImages = [];
  for (var file in newImages) {
    if (await file.length() > 5 * 1024 * 1024) {
      continue;
    }
    final webpFile = await convertToWebP(file);
    if (webpFile != null) processedImages.add(File(webpFile.path));
  }


  try {
    final String? result = await audioVM.saveAudio(
      id,
      AudioNote(
        id: note.id,
        title: note.title,
        notes: note.notes,
        imageUrls: note.imageUrls, // eski resimler zaten burada
      ),
      processedImages, // Firebase'e sadece yeni ve uygun dosyalar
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
*/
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
