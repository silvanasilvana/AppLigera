import 'package:flutter/material.dart';
import 'package:base1/main.dart';

void main() => runApp(const MyApp());

//STL, GUARDADO PARA PRESENTAR PESTAÑA
class foto extends StatelessWidget {
  const foto({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      home: Scaffold(
        //BARRA ARRIBA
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
                height: 250,
                width: 350,
                child: Image.asset('asssets/imageness/imagen.png'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
