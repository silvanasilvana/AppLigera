import 'package:flutter/material.dart';

class tshirt extends StatelessWidget {
  const tshirt({Key? key}) : super(key: key);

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
          //IMAGENES DENTRO DE CHILDRENS, "LOS HIJOS"
          children: [
            SizedBox(
              height: 650,
              width: 650,
              child: Image.asset('asssets/imageness/tshirt.jpg'),
            )
          ],
        ),
      ),
    );
  }
}
