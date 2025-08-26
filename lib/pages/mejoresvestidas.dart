import 'package:flutter/material.dart';

class mejoresvestidas extends StatelessWidget {
  const mejoresvestidas({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 255, 255),

      //APP BAR
      appBar: AppBar(
        title: Text('Fosse'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Color.fromARGB(255, 157, 146, 114),
      ),

      //CUERPO
      body: Center(
        child: Column(
          //TEXTO
          children: [
            Text(
              'Las mejores vestidas estaran cambiando, las ganadoras seran las que representen su estilo y expresen algo con su atuendo, sobre todo que esten a la moda ',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                  fontStyle: FontStyle.normal),
            ),
            //IMAGENES DENTRO DE CHILDRENS, "LOS HIJOS"
            //imagen1
            SizedBox(
              height: 250,
              width: 500,
              child: Image.asset('asssets/imageness/mv1.jpg'),
            ),

            //Espacio
            SizedBox(
              height: 12,
            ),

            SizedBox(
              height: 250,
              width: 500,
              child: Image.asset('asssets/imageness/mv2.jpg'),
            ),
          ],
        ),
      ),
    );
  }
}
