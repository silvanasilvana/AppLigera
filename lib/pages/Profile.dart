import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({Key? key}) : super(key: key);

  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 195, 192, 179),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 159, 155, 137),
        automaticallyImplyLeading: false,
        title: Text(
          'mi_perfil',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),

            // Avatar + Stats
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage:
                        AssetImage('asssets/imageness/default_profile.PNG'),
                  ),
                  SizedBox(width: 30),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStat("120", "Followers"),
                        _buildStat("180", "Following"),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 15),

            // Nombre de usuario, descripción y botón editar perfil
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  // Botón de Editar perfil
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.black),
                    ),
                    child: Text("Editar perfil",
                        style: TextStyle(color: Colors.black)),
                  ),
                  SizedBox(width: 20),

                  // Nombre de usuario y descripción
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Nombre de usuario",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Descripcion Usuario",
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Grid de posts
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 9,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, crossAxisSpacing: 2, mainAxisSpacing: 2),
              itemBuilder: (context, index) {
                return Container(
                  color: Colors.grey[400],
                  child: Image.asset(
                    'asssets/imageness/post${index % 8 + 1}.jpg',
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Color.fromARGB(255, 129, 125, 108),
        shape: CircularNotchedRectangle(),
        child: Container(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: Icon(Icons.brush_rounded, color: Colors.black),
                iconSize: 35,
                onPressed: () {
                  Navigator.pushNamed(context, '/');
                },
              ),
              IconButton(
                icon: Icon(Icons.checkroom, color: Colors.black),
                iconSize: 35,
                onPressed: () {
                  Navigator.pushNamed(context, '/elegir');
                },
              ),
              IconButton(
                icon: Icon(Icons.calendar_month, color: Colors.black),
                iconSize: 35,
                onPressed: () {
                  Navigator.pushNamed(context, '/mes');
                },
              ),
              IconButton(
                icon: Icon(Icons.search, color: Colors.black),
                iconSize: 35,
                onPressed: () {
                  Navigator.pushNamed(context, '/buscador');
                },
              ),
              IconButton(
                icon: Icon(Icons.person, color: Colors.black),
                iconSize: 35,
                onPressed: () {
                  Navigator.pushNamed(context, '/profile');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        Text(label),
      ],
    );
  }
}
