import 'dart:io';
import 'package:flutter/material.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_image/bottombar_media.dart';
import 'package:meetingmate/viewmodels/audioviewmodel/delete_imageviewmodel.dart';
import 'package:provider/provider.dart';

class ImagePreviewPage extends StatelessWidget {
  final File? imageFile; // Lokal dosya
  final String? imageUrl; // Firestore URL
  final int index; // Silme için gerekli
  final String noteId; // Hangi nota ait olduğu

  const ImagePreviewPage({
    super.key,
    this.imageFile,
    this.imageUrl,
    required this.index,
    required this.noteId,
  }) : assert(imageFile != null || imageUrl != null, "File veya URL olmalı");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Resim Önizleme"),
        actions: [
          // Sadece lokal resimler için silme butonu göster
          if (imageFile != null || imageUrl != null)
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.white),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text("Resmi Sil"),
                    content: const Text("Bu resmi silmek istediğinizden emin misiniz?"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text("İptal"),
                      ),
                      TextButton(
                        onPressed: () {
                          // noteId parametresi ile doğru nottan sil
                          context.read<DeleteImageViewModel>().deleteNoteById(noteId, imageUrl!);
                          context.read<MediaService>().removeImage(noteId, index);
                          print("image url: $imageUrl");
                          Navigator.of(ctx).pop(); // Dialog kapat
                          Navigator.of(context).pop(); // Önizleme sayfasını kapat
                        },
                        child: const Text("Sil", style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
      body: Center(
        child: imageFile != null
            ? Image.file(imageFile!)
            : Image.network(imageUrl!, fit: BoxFit.contain),
      ),
    );
  }
}

