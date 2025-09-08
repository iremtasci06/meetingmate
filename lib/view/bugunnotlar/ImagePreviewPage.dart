import 'dart:io';
import 'package:Notlarim/viewmodels/mediaviewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ImagePreviewPage extends StatelessWidget {
  final dynamic image; // File veya URL
  final String noteId;

  const ImagePreviewPage({super.key, required this.image, required this.noteId});

  @override
  Widget build(BuildContext context) {
    final mediaVM = context.watch<MediaViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Resim Önizleme"),
        actions: [
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: () {
              showDialog(
                context: context, // dışarıdaki context
                builder: (ctx) => AlertDialog(
                  backgroundColor: Colors.grey.shade800,
                  title: Text('Silmek istediğinize emin misiniz?',style: TextStyle(color: Colors.white),),
                  content: Text('Bu işlem geri alınamaz.',style: TextStyle(color: Colors.white,fontSize: 20)),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx), // dialog'u kapatır
                      child: Text('Hayır',style: TextStyle(color: Colors.white),),
                    ),
                    TextButton(
                      onPressed: () async {
                        if (image is File) {
                          mediaVM.removeImage(noteId, mediaVM.getImages(noteId).indexOf(image));
                        } else if (image is String) {
                          await mediaVM.deleteNoteById(noteId, image);
                        }

                        if (!ctx.mounted || !context.mounted) return; // güvenlik

                        Navigator.pop(ctx);     // dialog'u kapat
                        Navigator.pop(context); // sayfayı kapat
                      },
                      child: Text('Evet',style: TextStyle(color: Colors.red),),
                    ),

                  ],
                ),
              );
            },
          )
        ],
      ),
      body: Center(
        child: image is File
            ? Image.file(image, fit: BoxFit.contain)
            : Image.network(image, fit: BoxFit.contain),
      ),
    );
  }
}

