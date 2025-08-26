import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedImagePath = '';

  @override
  void initState() {
    super.initState();
    loadSavedImage();
  }

  // Cargar imagen guardada
  Future<void> loadSavedImage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      selectedImagePath = prefs.getString('savedImagePath') ?? '';
    });
  }

  // Guardar imagen seleccionada
  Future<void> saveImagePath(String path) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('savedImagePath', path);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Como se te ve tu outfit',
          style: TextStyle(color: Colors.black), // Color del texto a negro
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Color.fromARGB(255, 159, 155, 137),
        foregroundColor: Colors
            .black, // También puedes agregar esto para asegurarte que los íconos sean negros
      ),
      backgroundColor: Color.fromARGB(255, 195, 192, 179),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            selectedImagePath == ''
                ? Image.asset(
                    'asssets/imageness/mujer.png',
                    height: 500,
                    width: 180,
                    fit: BoxFit.fill,
                  )
                : Image.file(
                    File(selectedImagePath),
                    height: MediaQuery.of(context).size.height *
                        0.6, // 60% de la pantalla
                    width: MediaQuery.of(context).size.width *
                        0.9, // 90% del ancho
                    fit: BoxFit.cover,
                  ),
            SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                        Color.fromARGB(255, 129, 125, 108)),
                    padding: MaterialStateProperty.all(
                        const EdgeInsets.all(10)), // Reducido el padding
                  ),
                  onPressed: () async {
                    selectImage();
                  },
                  child: const Icon(
                    Icons.camera_alt, // Ícono de la cámara
                    size: 50, // Aumentado el tamaño del ícono a 50
                    color:
                        Color.fromARGB(255, 195, 192, 179), // Color del ícono
                  ),
                ),

                const SizedBox(width: 20), // Espacio entre los botones
                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                        Color.fromARGB(255, 129, 125, 108)),
                    padding: MaterialStateProperty.all(
                        const EdgeInsets.all(10)), // Reducido el padding
                  ),
                  onPressed: () {},
                  child: const Icon(
                    Icons.accessibility, // Ícono de una persona parada
                    size: 50, // Aumentado el tamaño del ícono
                    color:
                        Color.fromARGB(255, 195, 192, 179), // Color del ícono
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future selectImage() {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
          child: Container(
            height: 170,
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                Text(
                  'Select Image From !',
                  style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: () async {
                        String path = await selectImageFromGallery();
                        if (path != '') {
                          await saveImagePath(path);
                          setState(() {
                            selectedImagePath = path;
                          });
                          Navigator.pop(context);
                        } else {
                          showSnackBar("No Image Selected!");
                        }
                      },
                      child: imageOption(
                          'asssets/imageness/galeria.jpg', 'Gallery'),
                    ),
                    GestureDetector(
                      onTap: () async {
                        String path = await selectImageFromCamera();
                        if (path != '') {
                          await saveImagePath(path);
                          setState(() {
                            selectedImagePath = path;
                          });
                          Navigator.pop(context);
                        } else {
                          showSnackBar("No Image Captured!");
                        }
                      },
                      child:
                          imageOption('asssets/imageness/camara.jpg', 'Camera'),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget imageOption(String assetPath, String label) {
    return Card(
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Image.asset(assetPath, height: 60, width: 60),
            Text(label),
          ],
        ),
      ),
    );
  }

  selectImageFromGallery() async {
    XFile? file = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 10);
    return file?.path ?? '';
  }

  selectImageFromCamera() async {
    XFile? file = await ImagePicker()
        .pickImage(source: ImageSource.camera, imageQuality: 10);
    return file?.path ?? '';
  }

  void showSnackBar(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
