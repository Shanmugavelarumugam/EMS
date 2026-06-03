import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image/image.dart' as img;
import 'package:injectable/injectable.dart';

@lazySingleton
class CameraService {
  final ImagePicker _picker = ImagePicker();
  bool get _isSupportedPlatform =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  /// Capture photo from camera
  Future<String?> capturePhoto() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.front,
        imageQuality: 85,
      );

      if (photo == null) {
        return null;
      }

      return photo.path;
    } catch (e) {
      return null;
    }
  }

  /// Pick photo from gallery (fallback)
  Future<String?> pickPhoto() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (photo == null) {
        return null;
      }

      return photo.path;
    } catch (e) {
      return null;
    }
  }

  /// Compress image
  Future<File?> compressImage(String imagePath) async {
    try {
      final imageFile = File(imagePath);
      final bytes = await imageFile.readAsBytes();
      final image = img.decodeImage(bytes);

      if (image == null) {
        return null;
      }

      // Resize if too large
      final resized = image.width > 1024
          ? img.copyResize(image, width: 1024)
          : image;

      // Compress
      final compressed = img.encodeJpg(resized, quality: 85);

      // Save compressed image
      final compressedFile = File(
        imagePath.replaceAll('.jpg', '_compressed.jpg'),
      );
      await compressedFile.writeAsBytes(compressed);

      return compressedFile;
    } catch (e) {
      return null;
    }
  }

  /// Delete temporary photo
  Future<void> deletePhoto(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      // Ignore errors
    }
  }
}
