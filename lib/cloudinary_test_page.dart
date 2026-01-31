import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'cloudinaryUploader.dart';

class CloudinaryTestPage extends StatefulWidget {
  @override
  _CloudinaryTestPageState createState() => _CloudinaryTestPageState();
}

class _CloudinaryTestPageState extends State<CloudinaryTestPage> {
  String? _imageUrl;
  bool _isUploading = false;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickAndUpload() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    
    if (image != null) {
      setState(() => _isUploading = true);
      
      String? url = await CloudinaryUploader.uploadFile(image);
      
      setState(() {
        _imageUrl = url;
        _isUploading = false;
      });

      if (url != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("¡Subida con éxito!"), backgroundColor: Colors.green),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Test Cloudinary")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_imageUrl != null)
              Container(
                margin: EdgeInsets.all(20),
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(image: NetworkImage(_imageUrl!), fit: BoxFit.cover),
                ),
              )
            else
              Icon(Icons.image, size: 100, color: Colors.grey),
            
            SizedBox(height: 20),
            
            _isUploading 
              ? CircularProgressIndicator()
              : ElevatedButton.icon(
                  onPressed: _pickAndUpload,
                  icon: Icon(Icons.cloud_upload),
                  label: Text("Seleccionar y Subir"),
                  style: ElevatedButton.styleFrom(padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12)),
                ),
            
            if (_imageUrl != null) Padding(
              padding: const EdgeInsets.all(8.0),
              child: SelectableText(_imageUrl!, style: TextStyle(fontSize: 12, color: Colors.blue)),
            ),
          ],
        ),
      ),
    );
  }
}