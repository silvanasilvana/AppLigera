import 'package:flutter/material.dart';

class Buscador extends StatefulWidget {
  const Buscador({Key? key}) : super(key: key);

  @override
  _BuscadorState createState() => _BuscadorState();
}

class _BuscadorState extends State<Buscador> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 195, 192, 179),

      // APP BAR
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 159, 155, 137),
        automaticallyImplyLeading: false,

        // Estrella a la izquierda
        leading: IconButton(
          icon: Icon(Icons.star, color: Colors.black),
          iconSize: 30,
          onPressed: () {
            // Acción al presionar la estrella
          },
        ),

        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.black),
            iconSize: 30,
            onPressed: () {
              Navigator.pushNamed(context, '/buscador');
            },
          ),
          IconButton(
            icon: Icon(Icons.bookmark, color: Colors.black),
            iconSize: 30,
            onPressed: () {
              // Acción del banderín
            },
          ),
        ],
      ),

      // CUADRÍCULA DE FONDO
      body: GridView.count(
        padding: EdgeInsets.all(16),
        crossAxisCount: 2, // Dos cuadros por fila
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        children: List.generate(6, (index) {
          return Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 159, 155, 137),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    'Cuadro ${index + 1}',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              Positioned(
                top: 2, // Más arriba
                right: 2, // Mantén la posición en la esquina derecha
                child: IconButton(
                  icon: Icon(Icons.bookmark,
                      color: Color.fromARGB(255, 255, 255, 255)),
                  iconSize: 30, // Más grande
                  onPressed: () {
                    // Acción al presionar el ícono de bookmark
                  },
                ),
              ),
            ],
          );
        }),
      ),

      // BOTÓN FLOTANTE COLOR CAFÉ
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Acción del botón flotante
        },
        backgroundColor: Color.fromARGB(255, 129, 125, 109),
        child: Icon(
          Icons.add,
          color: Colors.black,
          size: 30,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      // NAV BAR INFERIOR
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
                onPressed: () {
                  Navigator.pushNamed(context, '/');
                },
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
