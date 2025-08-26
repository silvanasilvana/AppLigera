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
      body: Container(
        alignment: Alignment.topLeft,
        padding: EdgeInsets.all(32),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: Size(80, 10),
            textStyle: TextStyle(fontSize: 15),
            onPrimary: Colors.black,
            primary: Color.fromARGB(255, 157, 146, 114),
          ),
          child: Text('Blazer'),
          onPressed: () {
            Navigator.pushNamed(context, '/blazer');
          },
        ),
      ),
    );
  }
}
