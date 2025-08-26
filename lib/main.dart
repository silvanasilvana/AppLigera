import 'package:base1/borrar.dart';
import 'package:base1/creatuouftit/mes.dart';
import 'package:base1/creatuouftit/HomeScreen.dart';
import 'package:base1/creatuouftit/closet.dart';
import 'package:base1/creatuouftit/inferiores.dart';

import 'package:base1/creatuouftit/superiores.dart';
import 'package:base1/creatuouftit/superiores.dart';
import 'package:base1/pages/buscador.dart';

//import 'package:base1/dashed_border.dart';
import 'package:base1/pages/elegir.dart';
import 'package:base1/pages/Profile.dart';
import 'package:base1/removebg.dart';
import 'package:base1/tuarmario/blusa.dart';
import 'package:base1/creatuouftit/bottoms.dart';
import 'package:base1/tuarmario/jacket.dart';
import 'package:base1/tuarmario/jeans.dart';
import 'package:base1/tuarmario/shorts.dart';
import 'package:base1/tuarmario/tshirt.dart';
import 'package:flutter/material.dart';
import 'package:base1/pages/creatuoutfit.dart';
import 'package:base1/pages/foto.dart';
import 'package:base1/pages/inicio.dart';
import 'package:base1/pages/inspirate.dart';
import 'package:base1/pages/mejoresvestidas.dart';
import 'package:base1/pages/tendencias.dart';
import 'package:base1/creatuouftit/tuarmario.dart';

// import video remover background

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => creatuoutfit(),
          '/mejoresvestidas': (context) => const mejoresvestidas(),
          '/tendencias': (context) => tendencias(),
          '/tuarmario': (context) => const tuarmario(),
          '/inspirate': (context) => const inspirate(),
          '/mes': (context) => const Mes(),
          '/foto': (context) => const foto(),

          //Tu armario
          '/blusa': (context) => const blusa(),
          '/jacket': (context) => const jacket(),
          '/jeans': (context) => const jeans(),
          '/shorts': (context) => const shorts(),
          '/tshirt': (context) => const tshirt(),

          //Crea tu oufit
          '/closet': (context) => const closet(),
          '/bottoms': (context) => const bottoms(),
          '/superiores': (context) => Superiores(), // quite el const
          '/inferior': (context) => Inferiores(),

          '/HomeScreen': (context) => HomeScreen(),

          // Image picker
          '/elegir': (context) => const elegir(),

          //buscador
          '/buscador': (context) => const Buscador(),

          //perfil
          '/profile': (context) => const Profile(),
        });
  }
}
