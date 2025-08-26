import 'dart:io'; // Necesario para usar la clase File
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class Perfil extends StatefulWidget {
  const Perfil({Key? key}) : super(key: key);

  @override
  _PerfilState createState() => _PerfilState();
}

class _PerfilState extends State<Perfil> {
  int _selectedIndex = 0;
  final List<String> _routes = [
    '/creatuoutfit',
    '/elegir',
    '/tendencias',
    '/inspirate',
    '/mes'
  ];

  // Variables para la imagen de perfil y las fotos
  XFile? _profileImage;
  List<XFile> _galleryImages = [];

  // Listas de seguidores y seguidos
  List<String> followers = ['@luis_morales', '@ana_lopez', '@maria_perez'];
  List<String> following = ['@jorge_pez', '@luisa_mora', '@paola_fernandez'];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pushNamed(context, _routes[index]);
  }

  // Función para seleccionar la foto de perfil
  Future<void> _pickProfileImage() async {
    final ImagePicker _picker = ImagePicker();
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    setState(() {
      _profileImage = image;
    });
  }

  // Función para seleccionar imágenes de la galería
  Future<void> _pickGalleryImage() async {
    final ImagePicker _picker = ImagePicker();
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _galleryImages.add(image);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Color.fromARGB(255, 195, 192, 179), // Fondo de la pantalla

      // APP BAR
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 159, 155, 137),
        automaticallyImplyLeading: false,
      ),

      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Espacio entre la barra superior y la foto de perfil
            SizedBox(
                height: 20), // Ajusta el valor del height según lo que desees

            // Foto de perfil con el símbolo +
            GestureDetector(
              onTap: _pickProfileImage,
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50, // Reducido el tamaño de la foto de perfil
                    backgroundColor: Colors.grey[200],
                    backgroundImage: _profileImage != null
                        ? FileImage(
                            File(_profileImage!.path)) // Convertir XFile a File
                        : AssetImage('asssets/imageness/default_profile.PNG')
                            as ImageProvider,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: _pickProfileImage,
                      child: Container(
                        padding: EdgeInsets.all(4), // Reducido el padding
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          border: Border.all(color: Colors.grey, width: 1),
                        ),
                        child: Icon(
                          Icons.add,
                          color: Colors.black,
                          size: 20, // Reducido el tamaño del icono
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),

            // Nombre de usuario
            Text(
              'Usuario123',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              '¡Bienvenido a tu perfil!',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            SizedBox(height: 20),

            // Mostrar seguidores y seguidos
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Seguidores
                Column(
                  children: [
                    Text(
                      '${followers.length}',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      'Seguidores',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 50), // Espacio entre seguidores y seguidos
                // Seguidos
                Column(
                  children: [
                    Text(
                      '${following.length}',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      'Seguidos',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10),

            // Línea divisora
            Divider(
              color: Color.fromARGB(255, 129, 125, 108),
              thickness: 1, // Grosor de la línea
              indent: 40, // Espacio desde el inicio
              endIndent: 40, // Espacio hasta el final
            ),
            SizedBox(height: 10),

            // Sección de fotos subidas (ahora debajo de seguidores y seguidos)
            _galleryImages.isNotEmpty
                ? GridView.builder(
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 5,
                      mainAxisSpacing: 5,
                    ),
                    itemCount: _galleryImages.length,
                    itemBuilder: (context, index) {
                      return Image.file(
                        File(_galleryImages[index].path),
                        fit: BoxFit.cover,
                      );
                    },
                  )
                : Center(child: Text('No has subido fotos aún.')),
          ],
        ),
      ),

      // BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomAppBar(
        color: Color.fromARGB(255, 129, 125, 108),
        shape: CircularNotchedRectangle(),
        child: Container(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: Icon(Icons.brush_rounded, color: Colors.black),
                iconSize: 35,
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.checkroom, color: Colors.black),
                iconSize: 35,
                onPressed: () {
                  Navigator.pushNamed(context, '/elegir');
                },
              ),
              IconButton(
                icon: Icon(Icons.calendar_month, color: Colors.black),
                iconSize: 35,
                onPressed: () {
                  Navigator.pushNamed(context, '/mes');
                },
              ),
              IconButton(
                icon: Icon(Icons.search, color: Colors.black),
                iconSize: 35,
                onPressed: () {
                  Navigator.pushNamed(context, '/buscador');
                },
              ),
              IconButton(
                icon: Icon(Icons.person, color: Colors.black),
                iconSize: 35,
                onPressed: () {
                  Navigator.pushNamed(context, '/Profile');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
