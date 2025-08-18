import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MediaService extends ChangeNotifier {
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

}
