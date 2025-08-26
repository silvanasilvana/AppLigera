import 'package:flutter/material.dart';

void main() {
  runApp(elegir());
}

class elegir extends StatelessWidget {
  const elegir({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 195, 192, 179),
      appBar: AppBar(
        title: Text('Fosse'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Color.fromARGB(255, 159, 155, 137),
        automaticallyImplyLeading: false, // Esto quita la flecha de regreso
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/superiores');
              },
              child: Image.asset(
                'asssets/imageness/blusa.png', // Ruta de la imagen de blusa
                width: 100, // Tamaño de la imagen más grande
                height: 100, // Tamaño de la imagen más grande
              ),
              style: TextButton.styleFrom(
                minimumSize: Size(200, 80), // Botón más grande
                primary: Color.fromARGB(255, 0, 0, 0),
                backgroundColor: Color.fromARGB(255, 129, 125, 108),
                elevation: 8, // Más alto para efecto 3D
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30), // Puntas redondeadas
                ),
                side: BorderSide(
                    width: 1, color: Color.fromARGB(255, 159, 158, 150)),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/inferior');
              },
              child: Image.asset(
                'asssets/imageness/short.png', // Ruta de la imagen de short
                width: 100, // Tamaño de la imagen más grande
                height: 100, // Tamaño de la imagen más grande
              ),
              style: TextButton.styleFrom(
                minimumSize: Size(200, 80), // Botón más grande
                primary: Color.fromARGB(255, 0, 0, 0),
                backgroundColor: Color.fromARGB(255, 129, 125, 108),
                elevation: 8, // Más alto para efecto 3D
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30), // Puntas redondeadas
                ),
                side: BorderSide(
                    width: 1, color: Color.fromARGB(255, 159, 158, 150)),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Color.fromARGB(255, 129, 125, 108), // Color de fondo de la barra
        shape:
            CircularNotchedRectangle(), // Hace que el botón flotante encaje con la barra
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
                  Navigator.pushNamed(context, '/');
                  // Navega a la pantalla 'closet'
                },
              ),
              IconButton(
                icon: Icon(Icons.checkroom, color: Colors.black),
                iconSize: 35, // Tamaño aumentado de los iconos
                onPressed: () {
                  // Navega a la pantalla 'closet'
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
}
