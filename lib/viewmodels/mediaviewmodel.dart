import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meetingmate/models/audio_model.dart';
import 'package:meetingmate/services/audio_service.dart';
/*
class MediaViewModel extends ChangeNotifier{
  final ImagePicker _picker = ImagePicker();
  AudioService audioService = AudioService();
  List <dynamic> images=[];

  // Her notun ID'sine göre seçilmiş resimleri saklayan map
  final Map<String, List<File>> _noteImages = {};
  //

   Map<String, List<String>> _notemediaImages = {};

  //
  List<File> getImages(String noteId) => _noteImages[noteId] ?? [];

  // Kamera ile fotoğraf ekle
  Future<void> pickFromCamera(String noteId) async {
    final image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      if (_noteImages[noteId] == null) _noteImages[noteId] = [];
      _noteImages[noteId]!.add(File(image.path));
      notifyListeners();
    }
  }

  // Galeriden çoklu fotoğraf ekle
  Future<void> pickFromGallery(String noteId) async {
    final images = await _picker.pickMultiImage();
    if (images.isNotEmpty) {
      if (_noteImages[noteId] == null) _noteImages[noteId] = [];
      _noteImages[noteId]!.addAll(images.map((img) => File(img.path)));
      notifyListeners();
    }
  }

  // Belirli nottan bir resmi sil
  void removeImage(String noteId, int index) {
    _noteImages[noteId]?.removeAt(index);
    notifyListeners();
  }

  Future<void> deleteNoteById(String noteId, String url) async {
    if(images.indexOf(url) != -1){
      images.remove(url);
    }else{
      print('BÖYLE BİR URL YOK');
    }
   await audioService.deleteNoteById(noteId, url);
   notifyListeners();
  }
}*/
class MediaViewModel extends ChangeNotifier {
  final ImagePicker _picker = ImagePicker();
  AudioService audioService = AudioService();

  final Map<String, List<File>> _noteImages = {};
  final Map<String, List<String>> _noteUrls = {};

  List<File> getImages(String noteId) => _noteImages[noteId] ?? [];
  List<String> getUrls(String noteId) {
    return _noteUrls[noteId] ?? [];
  }

  List<dynamic> getAllImages(String noteId) {
    return [...getImages(noteId), ...getUrls(noteId)];
  }

  Future<void> pickFromCamera(String noteId) async {
    final image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      _noteImages.putIfAbsent(noteId, () => []);
      _noteImages[noteId]!.add(File(image.path));
      notifyListeners();
    }
  }

  Future<void> pickFromGallery(String noteId) async {
    final images = await _picker.pickMultiImage();
    if (images.isNotEmpty) {
      _noteImages.putIfAbsent(noteId, () => []);
      _noteImages[noteId]!.addAll(images.map((img) => File(img.path)));
      notifyListeners();
    }
  }

  void removeImage(String noteId, int index) {
    _noteImages[noteId]?.removeAt(index);
    notifyListeners();
  }
  void removeAll(String noteId){
    _noteImages.clear();
    notifyListeners();
  }

  Future<void> deleteNoteById(String noteId, String url) async {
    _noteUrls[noteId]?.remove(url);
    await audioService.deleteNoteById(noteId, url);
    notifyListeners();
  }

  void setUrls(String noteId, List<String> urls) {
    _noteUrls[noteId] = urls;
    notifyListeners();
  }
}
