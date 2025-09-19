import 'dart:io';
import 'dart:typed_data';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  File? _image;
  final picker = ImagePicker();
  String? _analysisResult;
  bool _isLoading = false;

  Future<void> _getImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);

    setState(() {
      if (pickedFile != null) {
        _image = File(pickedFile.path);
        _analysisResult = null; // Clear previous results
      } else {
        print('No image selected.');
      }
    });
  }

  Future<void> _analyzeImage() async {
    if (_image == null) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final model = FirebaseVertexAI.instance.generativeModel(model: 'gemini-1.5-flash');
      final Uint8List imageData = await _image!.readAsBytes();
      final content = Content.multi([
        TextPart('Identify the crop disease in this image and suggest a remedy.'),
        DataPart('image/jpeg', imageData),
      ]);

      final response = await model.generateContent([content]);

      setState(() {
        _analysisResult = response.text;
      });
    } catch (e) {
      setState(() {
        _analysisResult = 'Error analyzing image: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan Crop'),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const SizedBox(height: 20.0),
              const Text(
                'Upload an image of the affected crop',
                style: TextStyle(fontSize: 18.0),
              ),
              const SizedBox(height: 20.0),
              Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: _image == null
                    ? const Center(
                        child: Icon(
                          Icons.image,
                          size: 100.0,
                          color: Colors.grey,
                        ),
                      )
                    : Image.file(
                        _image!,
                        fit: BoxFit.cover,
                      ),
              ),
              const SizedBox(height: 20.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _getImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Take Picture'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _getImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Upload Image'),
                  ),
                ],
              ),
              const SizedBox(height: 20.0),
              if (_image != null)
                ElevatedButton(
                  onPressed: _isLoading ? null : _analyzeImage,
                  child: _isLoading
                      ? const CircularProgressIndicator()
                      : const Text('Analyze Image'),
                ),
              const SizedBox(height: 20.0),
              if (_analysisResult != null)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    _analysisResult!,
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
