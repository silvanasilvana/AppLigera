import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'dart:io';
import 'dart:ui';
import 'package:path_provider/path_provider.dart';
import 'dart:typed_data';
import 'package:flutter/rendering.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fosse',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: creatuoutfit(),
    );
  }
}

class creatuoutfit extends StatefulWidget {
  @override
  _creatuoutfitState createState() => _creatuoutfitState();
}

// Método para capturar la pantalla
Future<String> _captureScreenshot() async {
  // Lógica para capturar la pantalla
  return 'path_to_image'; // Deberías devolver el path de la imagen capturada
}

class _creatuoutfitState extends State<creatuoutfit> {
  List<File> _superioresImages = [];
  List<File> _inferioresImages = [];
  GlobalKey _globalKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  Future<void> _loadImages() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? superioresPaths = prefs.getStringList('saved_images');
    final List<String>? inferioresPaths =
        prefs.getStringList('saved_inferiores');

    if (superioresPaths != null) {
      setState(() {
        _superioresImages = superioresPaths.map((path) => File(path)).toList();
      });
    }
    if (inferioresPaths != null) {
      setState(() {
        _inferioresImages = inferioresPaths.map((path) => File(path)).toList();
      });
    }
  }

  Future<String> _captureScreenshot() async {
    RenderRepaintBoundary boundary =
        _globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    var image = await boundary.toImage(pixelRatio: 3.0);
    ByteData? byteData = await image.toByteData(format: ImageByteFormat.png);
    Uint8List pngBytes = byteData!.buffer.asUint8List();

    final directory = await getExternalStorageDirectory();
    final filePath = '${directory!.path}/captura_outfit.png';
    final file = File(filePath);
    await file.writeAsBytes(pngBytes);

    return filePath;
  }

  Future<void> _showOptions(String filePath) async {
    showModalBottomSheet(
      context: context,
      builder: (context) => Wrap(
        children: [
          ListTile(
            tileColor: Color.fromARGB(255, 195, 192, 179),
            leading: Icon(
              Icons.image_outlined,
              color: Colors.black,
            ),
            title: Text(
              "Guardar en galería",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black,
              ),
            ),
            onTap: () {
              _saveToGallery(filePath);
              Navigator.pop(context);
            },
          ),
          ListTile(
            tileColor: Color.fromARGB(255, 195, 192, 179),
            leading: Icon(
              Icons.whatsapp_outlined,
              color: Colors.green,
            ),
            title: Text(
              "Enviar a WhatsApp",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black,
              ),
            ),
            onTap: () {
              _sendToWhatsApp(filePath);
              Navigator.pop(context);
            },
          ),
          ListTile(
            tileColor: Color.fromARGB(255, 195, 192, 179),
            leading: Icon(
              Icons.share_outlined,
              color: Colors.blue,
            ),
            title: Text(
              "Compartir en redes sociales",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black,
              ),
            ),
            onTap: () {
              _shareImage(filePath);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Future<void> _saveToGallery(String filePath) async {
    final result = await ImageGallerySaver.saveFile(filePath);
    print("Imagen guardada en galería: $result");
  }

  Future<void> _sendToWhatsApp(String filePath) async {
    final url = "whatsapp://send?text=¡Mira mi outfit!&phone=";
    await Share.shareFiles([filePath], text: "¡Mira mi outfit!");
  }

  Future<void> _shareImage(String filePath) async {
    await Share.shareFiles([filePath], text: "¡Mi outfit de Fosse! 💖👕👖");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 195, 192, 179),
      appBar: AppBar(
        title: Text(''),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Color.fromARGB(255, 159, 155, 137),
        automaticallyImplyLeading: false,
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.calendar_today,
                size: 30, color: Colors.black), //icono arriba derecha
            onPressed: () async {
              final filePath = await _captureScreenshot();

              final prefs = await SharedPreferences.getInstance();
              List<String> imagePaths =
                  prefs.getStringList('capturas_outfit') ?? [];
              imagePaths.add(filePath);
              await prefs.setStringList('capturas_outfit', imagePaths);

              Navigator.pushNamed(context, '/mes');
            },
          ),
          IconButton(
            icon: Icon(Icons.send,
                size: 30, color: Colors.black), //icono arriba derecha
            onPressed: () async {
              final filePath = await _captureScreenshot();
              _showOptions(filePath);
            },
          ),
          IconButton(
            icon: Icon(Icons.accessibility,
                size: 39, color: Colors.black), //icono arriba derecha
            onPressed: () {
              Navigator.pushNamed(context, '/HomeScreen');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          RepaintBoundary(
            key: _globalKey,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  if (_superioresImages.isNotEmpty)
                    CarouselSlider(
                      options: CarouselOptions(
                          viewportFraction: 1.0,
                          height: 260.0,
                          autoPlay: false),
                      items: _superioresImages.map((file) {
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                                image: FileImage(file), fit: BoxFit.cover),
                          ),
                        );
                      }).toList(),
                    )
                  else
                    Padding(
                      padding: EdgeInsets.all(20),
                      child: Text("No hay imágenes en superiores",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  if (_inferioresImages.isNotEmpty)
                    CarouselSlider(
                      options: CarouselOptions(
                          viewportFraction: 1.0,
                          height: 260.0,
                          autoPlay: false),
                      items: _inferioresImages.map((file) {
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                                image: FileImage(file), fit: BoxFit.cover),
                          ),
                        );
                      }).toList(),
                    )
                  else
                    Padding(
                      padding: EdgeInsets.all(20),
                      child: Text("No hay imágenes en inferiores",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        color: Color.fromARGB(255, 129, 125, 108), // Color de fondo de la barra
        shape:
            CircularNotchedRectangle(), // Hace que el botón flotante encaje con la barra (aunque lo quitaremos)
        child: Container(
          height: 60, // Se mantiene la altura de la barra
          child: Row(
            mainAxisAlignment: MainAxisAlignment
                .spaceAround, // Distribuye los íconos de manera uniforme
            children: [
              IconButton(
                icon: Icon(Icons.brush_rounded, color: Colors.black),
                iconSize: 35, // Tamaño aumentado de los iconos
                onPressed: () {
                  // Navega a la pantalla 'closet'
                },
              ),
              IconButton(
                icon: Icon(Icons.checkroom, color: Colors.black),
                iconSize: 35, // Tamaño aumentado de los iconos
                onPressed: () {
                  // Navega a la pantalla 'closet'
                  Navigator.pushNamed(context, '/elegir');
                },
              ),
              IconButton(
                icon: Icon(Icons.calendar_month, color: Colors.black),
                iconSize: 35, // Tamaño aumentado de los iconos
                onPressed: () {
                  // Navega a la pantalla 'closet'
                  Navigator.pushNamed(context, '/mes');
                },
              ),
              IconButton(
                icon: Icon(Icons.search, color: Colors.black),
                iconSize: 35, // Tamaño aumentado de los iconos
                onPressed: () {
                  // Navega a la pantalla 'closet'
                  Navigator.pushNamed(context, '/buscador');
                },
              ),
              IconButton(
                icon: Icon(Icons.person, color: Colors.black),
                iconSize: 35, // Tamaño aumentado de los iconos
                onPressed: () {
                  // Navega a la pantalla 'closet'
                  Navigator.pushNamed(context, '/profile');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onItemTapped(int index) {
    // Aquí puedes agregar las acciones correspondientes para cada botón
    print("Ítem seleccionado: $index");
  }
}
