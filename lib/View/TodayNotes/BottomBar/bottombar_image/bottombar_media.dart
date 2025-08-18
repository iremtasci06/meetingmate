import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

/*class MediaService extends ChangeNotifier {
  final ImagePicker _picker = ImagePicker();
  List<XFile> _selectedImages = [];

  List<XFile> get selectedImages => _selectedImages;

  Future<void> pickFromCamera() async {
    final image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      _selectedImages.add(image);
      notifyListeners();
    }
  }

  Future<void> pickFromGallery() async {
    final images = await _picker.pickMultiImage(); // çoklu seçim
    if (images.isNotEmpty) {
      _selectedImages.addAll(images);
      notifyListeners();
    }
  }

  void removeImage(int index) {
    _selectedImages.removeAt(index);
    notifyListeners();
  }

  void clearImages() {
    _selectedImages.clear();
    notifyListeners();
  }

}*/
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meetingmate/viewmodels/audioviewmodel/delete_imageviewmodel.dart';
import 'package:provider/provider.dart';

class MediaService extends ChangeNotifier {
  final ImagePicker _picker = ImagePicker();

  // Her notun ID'sine göre seçilmiş resimleri saklayan map
  final Map<String, List<XFile>> _noteImages = {};

  // Belirli notun seçilmiş resimlerini getir
  List<XFile> getImages(String noteId) => _noteImages[noteId] ?? [];

  // Kamera ile fotoğraf ekle
  Future<void> pickFromCamera(String noteId) async {
    final image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      if (_noteImages[noteId] == null) _noteImages[noteId] = [];
      _noteImages[noteId]!.add(image);
      notifyListeners();
    }
  }

  // Galeriden çoklu fotoğraf ekle
  Future<void> pickFromGallery(String noteId) async {
    final images = await _picker.pickMultiImage();
    if (images.isNotEmpty) {
      if (_noteImages[noteId] == null) _noteImages[noteId] = [];
      _noteImages[noteId]!.addAll(images);
      notifyListeners();
    }
  }

  // Belirli nottan bir resmi sil
  void removeImage(String noteId, int index) {
    _noteImages[noteId]?.removeAt(index);
    notifyListeners();
  }

  // Belirli notun tüm resimlerini temizle
  void clearImages(String noteId) {
    _noteImages[noteId]?.clear();
    notifyListeners();
  }
}

