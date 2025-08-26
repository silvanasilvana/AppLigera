import 'package:flutter/material.dart';

class inspirate extends StatelessWidget {
  const inspirate({Key? key}) : super(key: key);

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
        child: Text('Inspirate'),
      ),
    );
  }
}
