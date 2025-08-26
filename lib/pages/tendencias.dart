import 'package:flutter/material.dart';

class tendencias extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
//APP BAR
      appBar: AppBar(
        title: Text('Fosse'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Color.fromARGB(255, 157, 146, 114),
      ),

      //BODY

      body: ListView(
        children: [
//Texto
          Text(
            'La informacion se estara actualizando para mantenerte al tanto.',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 15, color: Colors.black, fontStyle: FontStyle.normal),
          ),

          //FOTO 1
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'asssets/imageness/m1.png',
              width: 280,
              height: 280,
              fit: BoxFit.cover,
            ),
          ),

          //FOTO 2
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'asssets/imageness/m1.png',
              width: 280,
              height: 280,
              fit: BoxFit.cover,
            ),
          ),

          //FOTO 3
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'asssets/imageness/m1.png',
              width: 280,
              height: 280,
              fit: BoxFit.cover,
            ),
          ),

          //FOTO 4
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'asssets/imageness/m1.png',
              width: 280,
              height: 280,
              fit: BoxFit.cover,
            ),
          ),

          //FOTO 5
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'asssets/imageness/m1.png',
              width: 280,
              height: 280,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
