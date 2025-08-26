import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class Superiores extends StatefulWidget {
  const Superiores({Key? key}) : super(key: key);

  @override
  _SuperioresState createState() => _SuperioresState();
}

class _SuperioresState extends State<Superiores> {
  List<File> _imageFiles = [];
  bool _isDeleting = false;

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  // Método para seleccionar o tomar una foto y quitarle el fondo
  Future<void> _pickImage(ImageSource source) async {
    final ImagePicker _picker = ImagePicker();
    final XFile? image = await _picker.pickImage(source: source);

    if (image != null) {
      final File original = File(image.path);
      final File? processed = await _removeBackground(original);

      if (processed != null) {
        final savedImage = await _saveImageToStorage(processed);
        setState(() {
          _imageFiles.add(savedImage);
        });
        _saveImagePaths();
      } else {
        print('No se pudo procesar la imagen');
        // Opcional: guardar la imagen original si quieres
        // final savedImage = await _saveImageToStorage(original);
        // setState(() {
        //   _imageFiles.add(savedImage);
        // });
        // _saveImagePaths();
      }
    }
  }

  // Función para enviar la imagen al backend y recibir la imagen sin fondo
  Future<File?> _removeBackground(File originalImage) async {
    try {
      var uri = Uri.parse(
          "http://10.0.2.2:5000/remove-bg"); // Cambia a la IP de tu servidor si no usas emulador

      var request = http.MultipartRequest('POST', uri)
        ..files.add(
            await http.MultipartFile.fromPath('image', originalImage.path));

      var response = await request.send();

      if (response.statusCode == 200) {
        final dir = await getApplicationDocumentsDirectory();
        final outputPath =
            '${dir.path}/bg_removed_${DateTime.now().millisecondsSinceEpoch}.png';
        final file = File(outputPath);
        await response.stream.pipe(file.openWrite());
        return file;
      } else {
        print('Error al quitar fondo: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }

  // Guardar la imagen en el almacenamiento local
  Future<File> _saveImageToStorage(File imageFile) async {
    final directory = await getApplicationDocumentsDirectory();
    final String path =
        '${directory.path}/${DateTime.now().millisecondsSinceEpoch}.png';
    final File newImage = await imageFile.copy(path);
    return newImage;
  }

  // Guardar las rutas de las imágenes en SharedPreferences
  Future<void> _saveImagePaths() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> paths = _imageFiles.map((file) => file.path).toList();
    await prefs.setStringList('saved_images', paths);
  }

  // Cargar las imágenes almacenadas
  Future<void> _loadImages() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? savedPaths = prefs.getStringList('saved_images');
    if (savedPaths != null) {
      setState(() {
        _imageFiles = savedPaths.map((path) => File(path)).toList();
      });
    }
  }

  // Método para eliminar una imagen
  void _removeImage(int index) async {
    setState(() {
      _imageFiles.removeAt(index);
    });
    _saveImagePaths(); // Actualizar la lista guardada después de eliminar
  }

  // Método para mostrar opciones de selección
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

      // APP BAR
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

      // BODY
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
