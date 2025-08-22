import 'package:flutter/material.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_image/bottombar_media.dart';
import 'package:meetingmate/utils/fonts.dart';
import 'package:provider/provider.dart';

void FotoorGaleri(BuildContext context,String id){
  final mediaVM= Provider.of<MediaService>(context,listen:false);
  showDialog(
      context: context,
      builder: (ctx){
        return AlertDialog(
          title: Text('İşlem seçiniz',style: AppFonts.Firstfont(color: Colors.white),textAlign: TextAlign.center,),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 10,
          content: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                     mediaVM.pickFromCamera(id);
                     Navigator.of(ctx).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8), // Buton içi boşluk
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12), // Yuvarlak köşeler
                    ),
                    side: BorderSide(
                      color: Colors.white, // Border rengi
                      width: 2,           // Border kalınlığı
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.camera_alt, size: 28),
                      SizedBox(height: 6),
                      Text('Foto Çek'),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 10,),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    mediaVM.pickFromGallery(id);
                    Navigator.of(ctx).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8), // Buton içi boşluk
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12), // Yuvarlak köşeler
                    ),
                    side: BorderSide(
                      color: Colors.white, // Border rengi
                      width: 2,           // Border kalınlığı
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.image_search_sharp, size: 28),
                      SizedBox(height: 6),
                      Text('Foto Seç'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }
  );
}
