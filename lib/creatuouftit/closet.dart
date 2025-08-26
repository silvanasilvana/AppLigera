import 'package:flutter/material.dart';

class closet extends StatelessWidget {
  const closet({Key? key}) : super(key: key);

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
      body: Center(
        child: Column(
          children: <Widget>[
            //TEXTO

            Text(
              'Este es tu closet virtual donde puedes ver y agregar tu ropa.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                  fontStyle: FontStyle.normal),
            ),
            //Espacio entre imagen y botones
            SizedBox(
              height: 190,
            ),

//BOTONES
            //boton 1
            Container(
              alignment: Alignment.center,
              padding: EdgeInsets.all(32),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(200, 50),
                  textStyle: TextStyle(fontSize: 15),
                  onPrimary: Color.fromARGB(255, 135, 134, 126),
                  primary: Color.fromARGB(255, 195, 192, 179),
                ),
                child: Text('Prendas Superiores'),
                onPressed: () {
                  Navigator.pushNamed(
                      context, '/superiores'); //aquiiiiiiiiiiiiiiiiiiii
                },
              ),
            ),

            //boton 2
            Container(
              alignment: Alignment.center,
              padding: EdgeInsets.all(32),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(200, 50),
                  textStyle: TextStyle(fontSize: 15),
                  onPrimary: Color.fromARGB(255, 135, 134, 126),
                  primary: Color.fromARGB(255, 195, 192, 179),
                ),
                child: Text('Bottom'),
                onPressed: () {
                  Navigator.pushNamed(context, '/bottoms');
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
