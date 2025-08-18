import 'dart:io';

import 'package:flutter/material.dart';
import 'package:meetingmate/utils/BottomBar/bottombar_image/bottombar_media.dart';
import 'package:provider/provider.dart';

/*class ImagePreviewPage extends StatelessWidget {
  final File imageFile;
  const ImagePreviewPage({super.key, required this.imageFile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("Resim Önizleme")),
      body: Center(
        child: Image.file(imageFile),
      ),
    );
  }
}*/
class ImagePreviewPage extends StatelessWidget {
  final File imageFile;
  final int index; // Silmek için gerekli
  const ImagePreviewPage({super.key, required this.imageFile, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Resim Önizleme"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              // Silme onayı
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
                        // Provider üzerinden sil
                        context.read<MediaService>().removeImage(index);
                        Navigator.of(ctx).pop(); // Dialog kapat
                        Navigator.of(context).pop(); // Önizleme sayfasını kapat
                      },
                      child: const Text("Sil", style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
          )
        ],
      ),
      body: Center(
        child: Image.file(imageFile),
      ),
    );
  }
}
