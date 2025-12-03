import 'dart:convert';
import 'package:camera/camera.dart';

class CameraService {
  Future<String> captureImage(CameraController controller) async {
    final file = await controller.takePicture();
    final bytes = await file.readAsBytes();
    return base64Encode(bytes);
  }
}
