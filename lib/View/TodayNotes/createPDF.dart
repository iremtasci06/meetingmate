import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:meetingmate/models/audio_model.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/services.dart' show rootBundle;
import 'package:provider/provider.dart';

/*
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
      return pw.Font.ttf(await rootBundle.load('assets/fonts/Merriweather.ttf'));
    default:
      return pw.Font.helvetica();
  }
}

void createPdf(BuildContext context, AudioNote note, List<dynamic> images) {
  showDialog(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        title: const Text("Create PDF"),
        content: const Text("Bu notu pdf yapmak istediğinizden emin misiniz?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("İptal"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(ctx).pop(); // dialog kapat
              await PDF(context, note, images);
            },
            child: const Text("Tamam", style: TextStyle(color: Colors.red)),
          ),
        ],
      );
    },
  );
}

Future<void> PDF(
    BuildContext context, AudioNote note, List<dynamic> imageUrls) async {
  final font = context.read<BottomBarProvider>().selectedFont;
  final customFont = await loadFont(font);
  final color = context.read<BottomBarProvider>().selectedtextColor ??
      AppColors.darkyellow;
  final titlecolor = context.read<BottomBarProvider>().selectedtitleColor ??
      AppColors.darkyellow;

  PdfColor toPdfColor(Color color) {
    return PdfColor.fromInt(color.value);
  }

  final pdf = pw.Document();

  // 🔹 Tüm resim isteklerini paralel yap
  final responses = await Future.wait(
    imageUrls.map((url) => http.get(Uri.parse(url))),
  );

  // 🔹 Gelen yanıtları dönüştür
  final List<pw.Widget> pdfImages = responses.map((response) {
    final bytes = response.bodyBytes;
    final image = pw.MemoryImage(bytes);
    return pw.Column(
      children: [
        pw.Image(image, width: 200, fit: pw.BoxFit.contain),
        pw.SizedBox(height: 10),
      ],
    );
  }).toList();

  pdf.addPage(
    pw.MultiPage(
      build: (context) => [
        pw.Text(
          note.title,
          style: pw.TextStyle(
            fontSize: 24,
            fontWeight: pw.FontWeight.bold,
            font: customFont,
            color: toPdfColor(titlecolor),
          ),
        ),
        pw.SizedBox(height: 20),
        pw.Text(
          note.notes,
          style: pw.TextStyle(
            fontSize: 16,
            font: customFont,
            color: toPdfColor(color),
          ),
        ),
        pw.SizedBox(height: 20),
        ...pdfImages,
      ],
    ),
  );

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: CustomAppBar(title: 'PDF Önizleme'),
        body: PdfPreview(
          build: (format) async => pdf.save(),
          allowPrinting: true,
          allowSharing: true,
          canChangePageFormat: true,
          canChangeOrientation: true,
        ),
      ),
    ),
  );
}
*/
import 'dart:typed_data';

// Resim önbelleği
final Map<String, Uint8List> cachedImages = {};


Future<Uint8List> fetchCompressedImage(String url) async {
  final bytes = await fetchImage(url); // cache fonksiyonunu kullan
  final compressed = await FlutterImageCompress.compressWithList(
    bytes,
    minHeight: 800, // max boyut
    minWidth: 800,
    quality: 80, // kalite
  );
  return compressed;
}

// Resim fetch ve cache fonksiyonu
Future<Uint8List> fetchImage(String url) async {
  if (cachedImages.containsKey(url)) {
    return cachedImages[url]!;
  } else {
    final response = await http.get(Uri.parse(url));
    final bytes = response.bodyBytes;
    cachedImages[url] = bytes;
    return bytes;
  }
}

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
      return pw.Font.ttf(await rootBundle.load('assets/fonts/Merriweather.ttf'));
    default:
      return pw.Font.helvetica();
  }
}

void createPdf(BuildContext context, AudioNote note, List<dynamic> images) {
  showDialog(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        title: const Text("Create PDF"),
        content: const Text("Bu notu PDF yapmak istediğinizden emin misiniz?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("İptal"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              await PDF(context, note, images);
            },
            child: const Text("Tamam", style: TextStyle(color: Colors.red)),
          ),
        ],
      );
    },
  );
}

Future<void> PDF(BuildContext context, AudioNote note, List<dynamic> imageUrls) async {
  final font = context.read<BottomBarProvider>().selectedFont;
  final customFont = await loadFont(font);
  final color = context.read<BottomBarProvider>().selectedtextColor ?? AppColors.darkyellow;
  final titlecolor = context.read<BottomBarProvider>().selectedtitleColor ?? AppColors.darkyellow;

  PdfColor toPdfColor(Color color) => PdfColor.fromInt(color.value);

  final pdf = pw.Document();

  // 🔹 Resimleri paralel fetch et ve cache kullan
  final List<Uint8List> imagesBytes = await Future.wait(
    imageUrls.map((url) => fetchCompressedImage(url.toString())),
  );

  final List<pw.Widget> pdfImages = imagesBytes.map((bytes) {
    final image = pw.MemoryImage(bytes);
    return pw.Column(
      children: [
        pw.Image(image, width: 200, fit: pw.BoxFit.contain),
        pw.SizedBox(height: 10),
      ],
    );
  }).toList();

  pdf.addPage(
    pw.MultiPage(
      build: (context) => [
        pw.Text(
          note.title,
          style: pw.TextStyle(
            fontSize: 24,
            fontWeight: pw.FontWeight.bold,
            font: customFont,
            color: toPdfColor(titlecolor),
          ),
        ),
        pw.SizedBox(height: 20),
        pw.Text(
          note.notes,
          style: pw.TextStyle(
            fontSize: 16,
            font: customFont,
            color: toPdfColor(color),
          ),
        ),
        pw.SizedBox(height: 20),
        ...pdfImages,
      ],
    ),
  );

  // PDF önizleme sayfası
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: CustomAppBar(title: 'PDF Önizleme'),
        body: PdfPreview(
          build: (format) async => pdf.save(),
          allowPrinting: true,
          allowSharing: true,
          canChangePageFormat: true,
          canChangeOrientation: true,
        ),
      ),
    ),
  );
}


