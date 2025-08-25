import 'dart:io';
import 'package:flutter/material.dart';
import 'package:meetingmate/View/Notes/addnotepage.dart';
import 'package:meetingmate/viewmodels/mediaviewmodel.dart';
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
                  title: Text('Silmek istediğinize emin misiniz?'),
                  content: Text('Bu işlem geri alınamaz.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx), // dialog'u kapatır
                      child: Text('Hayır'),
                    ),
                    TextButton(
                      onPressed: () async {
                        if (image is File) {
                          mediaVM.removeImage(noteId, mediaVM.getImages(noteId).indexOf(image));
                        }
                        else if (image is String) {
                          await mediaVM.deleteNoteById(noteId, image);
                        }

                        Navigator.pop(ctx); // dialog'u kapat
                        Navigator.pop(context); // sayfayı kapat ve not sayfasına dön
                      },
                      child: Text('Evet'),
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

