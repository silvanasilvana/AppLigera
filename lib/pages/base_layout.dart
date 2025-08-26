import 'package:flutter/material.dart';

class BaseLayout extends StatefulWidget {
  final Widget body;
  const BaseLayout({Key? key, required this.body}) : super(key: key);

  @override
  _BaseLayoutState createState() => _BaseLayoutState();
}

class _BaseLayoutState extends State<BaseLayout> {
  int _selectedIndex = 0;
  final List<String> _routes = [
    '/creatuoutfit',
    '/elegir',
    '/tendencias',
    '/inspirate',
    '/mes'
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pushNamed(context, _routes[index]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Color.fromARGB(255, 195, 192, 179), // Fondo de la pantalla
      appBar: AppBar(
        backgroundColor:
            Color.fromARGB(255, 159, 155, 137), // Color de fondo de la app bar
      ),
      body: widget.body, // Aquí se pasa el contenido de cada página
      bottomNavigationBar: BottomAppBar(
        color: Color.fromARGB(255, 129, 125, 108), // Color de fondo de la barra
        shape: CircularNotchedRectangle(),
        child: Container(
          height: 60, // Se mantiene la altura de la barra
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: Icon(Icons.brush_rounded,
                    color: Color.fromARGB(255, 0, 0, 0)),
                iconSize: 35,
                onPressed: () => _onItemTapped(0),
              ),
              IconButton(
                icon:
                    Icon(Icons.checkroom, color: Color.fromARGB(255, 0, 0, 0)),
                iconSize: 35,
                onPressed: () => _onItemTapped(1),
              ),
              IconButton(
                icon: Icon(Icons.calendar_month,
                    color: Color.fromARGB(255, 0, 0, 0)),
                iconSize: 35,
                onPressed: () => _onItemTapped(2),
              ),
              IconButton(
                icon: Icon(Icons.search, color: Color.fromARGB(255, 0, 0, 0)),
                iconSize: 35,
                onPressed: () => _onItemTapped(3),
              ),
              IconButton(
                icon: Icon(Icons.person, color: Color.fromARGB(255, 0, 0, 0)),
                iconSize: 35,
                onPressed: () => _onItemTapped(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
