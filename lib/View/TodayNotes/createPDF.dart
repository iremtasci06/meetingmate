import 'package:flutter/material.dart';
import 'package:meetingmate/models/audio_model.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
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
      return pw.Font.ttf(await rootBundle.load('assets/fonts/Merriweather.ttf'));
    default:
      return pw.Font.helvetica();
  }
}

void createPdf(BuildContext context,note,images){
  showDialog(
      context: context,
      builder: (ctx){
        return AlertDialog(
          title: const Text("Create PDF"),
          content: const Text("Bu notu pdf yapmak istediğinizden emin misiniz?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text("İptal"),
            ),
            TextButton(
              onPressed: () {
                PDF(context,note, images);
                Navigator.of(ctx).pop();
              },
              child: const Text("Tamam", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      }
  );
}
void PDF(BuildContext context,AudioNote note, List<String> imageUrls) async {
  final font = context.read<BottomBarProvider>().selectedFont;
  final customFont = await loadFont(font);
  final color = context.read<BottomBarProvider>().selectedtextColor ?? AppColors.darkyellow;
  final titlecolor = context.read<BottomBarProvider>().selectedtitleColor ?? AppColors.darkyellow;
  PdfColor toPdfColor(Color color) {
    return PdfColor.fromInt(color.value);
  }
  final pdf = pw.Document();
  final List<pw.Widget> pdfImages = [];

  for (String url in imageUrls) {
    print("IMAGEURLS: $imageUrls");
    final response = await http.get(Uri.parse(url));
    final bytes = response.bodyBytes;
    final image = pw.MemoryImage(bytes);
    pdfImages.add(pw.Column(
      children: [
        pw.Image(image,width: 200,fit: pw.BoxFit.contain),
        pw.SizedBox(height: 10),
      ],
    ));
  }

  pdf.addPage(
    pw.MultiPage(
      build: (context) => [
        pw.Text(note.title,
            style: pw.TextStyle( fontSize: 24, fontWeight: pw.FontWeight.bold,font:customFont,color: toPdfColor(titlecolor))),
        pw.SizedBox(height: 20),
        pw.Text(note.notes, style: pw.TextStyle(fontSize: 16,font:customFont,color: toPdfColor(color))),
        pw.SizedBox(height: 20),
        ...pdfImages,
      ],
    ),
  );

  await Printing.layoutPdf(onLayout: (format) async => pdf.save());
}
