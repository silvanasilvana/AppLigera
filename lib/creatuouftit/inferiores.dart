import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Inferiores extends StatefulWidget {
  const Inferiores({Key? key}) : super(key: key);

  @override
  _InferioresState createState() => _InferioresState();
}

class _InferioresState extends State<Inferiores> {
  List<File> _imageFiles = [];
  bool _isDeleting = false;

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  Future<void> _pickImage(ImageSource source) async {
    final ImagePicker _picker = ImagePicker();
    final XFile? image = await _picker.pickImage(source: source);

    if (image != null) {
      final savedImage = await _saveImageToStorage(File(image.path));
      setState(() {
        _imageFiles.add(savedImage);
      });
      _saveImagePaths();
    }
  }

  Future<File> _saveImageToStorage(File imageFile) async {
    final directory = await getApplicationDocumentsDirectory();
    final String path =
        '${directory.path}/${DateTime.now().millisecondsSinceEpoch}.png';
    final File newImage = await imageFile.copy(path);
    return newImage;
  }

  Future<void> _saveImagePaths() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> paths = _imageFiles.map((file) => file.path).toList();
    await prefs.setStringList('saved_inferiores', paths);
  }

  Future<void> _loadImages() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? savedPaths = prefs.getStringList('saved_inferiores');
    if (savedPaths != null) {
      setState(() {
        _imageFiles = savedPaths.map((path) => File(path)).toList();
      });
    }
  }

  void _removeImage(int index) async {
    setState(() {
      _imageFiles.removeAt(index);
    });
    _saveImagePaths();
  }

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.camera),
              title: Text("Tomar foto"),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_library),
              title: Text("Seleccionar de galería"),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Fosse'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Color.fromARGB(255, 157, 146, 114),
        actions: <Widget>[
          IconButton(
            icon: Icon(
              _isDeleting ? Icons.cancel : Icons.edit_outlined,
              color: Colors.black,
            ),
            onPressed: () {
              setState(() {
                _isDeleting = !_isDeleting;
              });
            },
          ),
          IconButton(
            icon: Icon(
              Icons.add_circle_outline_sharp,
              color: Colors.black,
            ),
            onPressed: _showImagePickerOptions,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _imageFiles.isEmpty
                ? Center(child: Text("No hay imágenes seleccionadas"))
                : GridView.builder(
                    padding: EdgeInsets.all(10),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 5,
                      mainAxisSpacing: 5,
                    ),
                    itemCount: _imageFiles.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: _isDeleting ? () => _removeImage(index) : null,
                        child: Stack(
                          children: [
                            Image.file(_imageFiles[index],
                                fit: BoxFit.cover, width: double.infinity),
                            if (_isDeleting)
                              Positioned(
                                top: 5,
                                right: 5,
                                child: CircleAvatar(
                                  backgroundColor: Colors.red,
                                  radius: 12,
                                  child: Icon(Icons.close,
                                      color: Colors.white, size: 16),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
