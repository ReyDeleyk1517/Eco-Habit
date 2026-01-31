import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class CloudinaryUploader {
  static const String cloudName = "dwmhixhdd";
  static const String uploadPreset = "ecohabit";

  static Future<String?> uploadFile(XFile file) async {
    try {
      final url = Uri.parse('https://api.cloudinary.com/v1_1/$cloudName/image/upload');
      
      final request = http.MultipartRequest('POST', url)
        ..fields['upload_preset'] = uploadPreset
        ..files.add(await http.MultipartFile.fromPath('file', file.path));

      final response = await request.send();
      final responseData = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        final data = json.decode(responseData);
        return data['secure_url']; // Esta es la URL que guardaremos
      } else {
        print("Error Cloudinary: $responseData");
        return null;
      }
    } catch (e) {
      print("Error en la petición: $e");
      return null;
    }
  }
}