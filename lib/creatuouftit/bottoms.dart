import 'package:flutter/material.dart';

class bottoms extends StatelessWidget {
  const bottoms({Key? key}) : super(key: key);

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
        actions: <Widget>[
          IconButton(
            icon: Icon(
              Icons.edit_outlined,
              color: Color.fromARGB(255, 0, 0, 0),
            ),
            onPressed: () {
              //Do thing
            },
          ),

          IconButton(
            icon: Icon(
              Icons.add_circle_outline_sharp,
              color: Color.fromARGB(255, 0, 0, 0),
            ),
            onPressed: () {
              //Do thing
            },
          ),

          //ACABA APP BAR
        ],
      ),
      body: Center(
        child: Text('Tops'),
      ),
    );
  }
}
