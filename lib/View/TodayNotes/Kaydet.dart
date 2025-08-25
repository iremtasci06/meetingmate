import 'package:flutter/material.dart';
import 'dart:io';
import 'package:meetingmate/models/audio_model.dart';
import 'package:meetingmate/viewmodels/audioviewmodel/addviewmodel.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';

Future<void> Kaydet(
    BuildContext context,
    String id,
    AudioNote note,
    List<XFile> images,
    ) async {
  final audioVM = context.read<AudioViewModel>();

  // XFile'ları File listesine çevir
  List<File> imageFiles = images.map((xfile) => File(xfile.path)).toList();

  try {
    final String? result = await audioVM.saveAudio(
      id,
      AudioNote(
        id: note.id,
        title: note.title,
        notes: note.notes,
        imageUrls: note.imageUrls,
      ),
      imageFiles,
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
