import 'package:flutter/material.dart';

class tuarmario extends StatelessWidget {
  const tuarmario({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        title: Text('Fosse'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Color.fromARGB(255, 157, 146, 114),
      ),

      //botones
      body: Center(
        child: Column(
          children: <Widget>[
            //TEXTO

            Text(
              'Tienes una prenda pero no sabes como usarla, en esta seccion te damos ideas. Solo selecciona el nombre de la prenda!!',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                  fontStyle: FontStyle.normal),
            ),

            //boton 1
            Container(
              alignment: Alignment.topLeft,
              padding: EdgeInsets.all(32),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(170, 40),
                  textStyle: TextStyle(fontSize: 15),
                  onPrimary: Colors.black,
                  primary: Color.fromARGB(255, 157, 146, 114),
                ),
                child: Text('Blusa'),
                onPressed: () {
                  Navigator.pushNamed(context, '/blusa');
                },
              ),
            ),

            //boton 2
            Container(
              alignment: Alignment.topLeft,
              padding: EdgeInsets.all(32),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(170, 40),
                  textStyle: TextStyle(fontSize: 15),
                  onPrimary: Colors.black,
                  primary: Color.fromARGB(255, 157, 146, 114),
                ),
                child: Text('Jacket'),
                onPressed: () {
                  Navigator.pushNamed(context, '/jacket');
                },
              ),
            ),

            //boton 3
            Container(
              alignment: Alignment.topLeft,
              padding: EdgeInsets.all(32),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(170, 40),
                  textStyle: TextStyle(fontSize: 15),
                  onPrimary: Colors.black,
                  primary: Color.fromARGB(255, 157, 146, 114),
                ),
                child: Text('Jeans'),
                onPressed: () {
                  Navigator.pushNamed(context, '/jeans');
                },
              ),
            ),

            //boton 4
            Container(
              alignment: Alignment.topLeft,
              padding: EdgeInsets.all(32),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(170, 40),
                  textStyle: TextStyle(fontSize: 15),
                  onPrimary: Colors.black,
                  primary: Color.fromARGB(255, 157, 146, 114),
                ),
                child: Text('Shorts'),
                onPressed: () {
                  Navigator.pushNamed(context, '/shorts');
                },
              ),
            ),

            //boton 5
            Container(
              alignment: Alignment.topLeft,
              padding: EdgeInsets.all(32),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(170, 40),
                  textStyle: TextStyle(fontSize: 15),
                  onPrimary: Colors.black,
                  primary: Color.fromARGB(255, 157, 146, 114),
                ),
                child: Text('T-Shirt'),
                onPressed: () {
                  Navigator.pushNamed(context, '/tshirt');
                },
              ),
            ),
            //acaban botones
          ],
        ),
      ),
    );
  }
}
