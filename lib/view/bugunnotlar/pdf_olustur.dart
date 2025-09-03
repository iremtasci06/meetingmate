import 'dart:io';
import 'package:Notlarim/models/audio_model.dart';
import 'package:Notlarim/utils/appBar.dart';
import 'package:Notlarim/utils/color.dart';
import 'package:Notlarim/viewmodels/all.providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/services.dart' show rootBundle;
import 'package:provider/provider.dart';

Future<pw.Font> loadFont(String fontName) async {
  switch (fontName) {
    case 'Roboto':
      return pw.Font.ttf(await rootBundle.load('assets/fonts/Roboto.ttf'));
    case 'Open Sans':
      return pw.Font.ttf(await rootBundle.load('assets/fonts/OpenSans.ttf'));
    case 'Oswald':
      return pw.Font.ttf(await rootBundle.load('assets/fonts/Oswald.ttf'));
    case 'Montserrat':
      return pw.Font.ttf(await rootBundle.load('assets/fonts/Montserrat.ttf'));
    case 'Merriweather':
      return pw.Font.ttf(
        await rootBundle.load('assets/fonts/Merriweather.ttf'),
      );
    default:
      return pw.Font.helvetica();
  }
}

void createPdf(
  BuildContext context,
  AudioNote note,
  List<dynamic> images,
  String id,
) {
  if (images.every((img) => img is! File)) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade800,

          title: Row(
            children: [
              Icon(Icons.picture_as_pdf_outlined, color: AppColors.mor2),
              SizedBox(width: 5),
              const Text(
                "Pdf Oluştur",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
          content: const Text(
            "Bu notu PDF yapmak istediğinizden emin misiniz?",
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.grey.shade600,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
              ),
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text("İptal"),
            ),
            TextButton(
              style: TextButton.styleFrom(
                backgroundColor: AppColors.mor2,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
              ),
              onPressed: () async {
                Navigator.of(ctx).pop();
                await PDF(context, note, images, id);
              },
              child: const Text("Tamam", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  } else {
    EasyLoading.showInfo('Önce Kaydetmelisiniz !');
  }
}

Future<void> PDF(
  BuildContext context,
  AudioNote note,
  List<dynamic> imageUrls,
  String id,
) async {
  final fontName = context.read<BottomBarProvider>().getStyle(id).font;
  final customFont = await loadFont(fontName);
  final textColor = context.read<BottomBarProvider>().getStyle(id).textColor;
  final titleColor = context.read<BottomBarProvider>().getStyle(id).titleColor;
  await Future.wait(
    imageUrls.map((url) async {
      final response = await http.get(Uri.parse(url));
      return pw.MemoryImage(response.bodyBytes);
    }),
  );
  EasyLoading.show(status: 'PDF hazırlanıyor...');

  try {
    // PDF üretimi isolate içinde yapılacak
    final pdfData = await compute(_buildPdf, {
      'note': note,
      'imageUrls': imageUrls,
      'font': customFont,
      'textColor': textColor.value,
      'titleColor': titleColor.value,
    });

    EasyLoading.dismiss();

    // PDF önizleme aç
    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder:
              (_) => Scaffold(
                appBar: CustomAppBar(title: 'PDF Önizleme'),
                body: PdfPreview(
                  build: (format) async => pdfData,
                  allowPrinting: true,
                  allowSharing: true,
                  canChangePageFormat: true,
                  canChangeOrientation: true,
                ),
              ),
        ),
      );
    }
  } catch (e) {
    EasyLoading.dismiss();
    EasyLoading.showError('PDF oluşturulamadı: $e');
    print('$e');
  }
}

// Isolate fonksiyonu
Future<Uint8List> _buildPdf(Map<String, dynamic> args) async {
  final AudioNote note = args['note'];
  final pw.Font customFont = args['font'];
  final int textColorInt = args['textColor'];
  final int titleColorInt = args['titleColor'];
  final List<String> imageUrls = List<String>.from(args['imageUrls']);

  PdfColor toPdfColor(int colorValue) {
    return PdfColor.fromInt(colorValue);
  }

  final pdf = pw.Document();
  // Resimleri sırayla indir
  final List<pw.Widget> pdfImages = [];
  for (final url in imageUrls) {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final image = pw.MemoryImage(response.bodyBytes);
        pdfImages.add(
          pw.Column(
            children: [
              pw.Padding(
                padding: pw.EdgeInsets.all(10),
                child: pw.Image(
                  image,
                  width: 150,
                  height: 150,
                  fit: pw.BoxFit.cover,
                ),
              ),
            ],
          ),
        );
      }
    } catch (_) {
      // Resim yüklenmezse atla
      continue;
    }
  }
  final List<pw.Widget> rows = [];
  for (int i = 0; i < pdfImages.length; i += 2) {
    // Her row için maksimum 2 resim
    final rowChildren = <pw.Widget>[];
    rowChildren.add(pdfImages[i]);
    if (i + 1 < pdfImages.length) {
      rowChildren.add(pdfImages[i + 1]);
    }

    rows.add(
      pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.start,
        children: rowChildren,
      ),
    );
  }

  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(32),
      build:
          (context) => [
            // Başlık
            pw.Center(
              child: pw.Text(
                note.title,
                style: pw.TextStyle(
                  fontSize: 28,
                  fontWeight: pw.FontWeight.bold,
                  font: customFont,
                  color: toPdfColor(titleColorInt),
                ),
              ),
            ),
            pw.SizedBox(height: 24),

            // İçerik
            pw.Text(
              note.notes,
              style: pw.TextStyle(
                fontSize: 16,
                font: customFont,
                color: toPdfColor(textColorInt),
                height: 1.5, // satır yüksekliği ile okunabilirlik
              ),
              textAlign: pw.TextAlign.justify,
            ),
            pw.SizedBox(height: 24),

            /*pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.start,
          children: pdfImages, // zaten widget listesi
        ),*/
            pw.Column(children: rows),
            pw.Container(
              width: double.infinity, // sayfa genişliğini kapla
              padding: const pw.EdgeInsets.symmetric(
                vertical: 10,
              ), // üst-alt boşluk
              child: pw.Center(
                child: pw.Text(
                  'Akilli Defter',
                  style: pw.TextStyle(
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.grey, // yazı beyaz
                  ),
                ),
              ),
            ),
          ],
    ),
  );

  return pdf.save();
}
