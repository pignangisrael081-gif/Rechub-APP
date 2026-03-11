import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/formulaire.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // on peut ajouter des variables

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFD700), // amberAccent color
        title: const Text(
          'RECYHUB',
          style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
        ),
        actions: [Icon(Icons.search), Icon(Icons.menu), Icon(Icons.home)],
      ),
      body: Center(
        child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset('assets/images/image.png', height: 90),

                Text('Bienvenue sur la plateforme Recyhub'),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        'assets/images/image.png',
                        width: MediaQuery.of(context).size.width -40,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Image.asset('assets/images/slazzer-preview-hki21.png', height: 30, width: 30),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Des ordures qui vous déranges ?',
                    style: TextStyle(color: Colors.green),
                  ),
                ),

          // GestureDetector pour rendre le container cliquable et naviguer vers la page des régions
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Formulaire()),
                    );
                  },
                  child: Container(
                    height: 50,
                    width: 200,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        'Demander une collecte',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Types de déchets',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Image.asset('assets/images/dechet.jfif', height: 50),
                        Text(
                          'Organiques',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(width: 20),
                    Column(
                      children: [
                        Image.asset('assets/images/plastiques.jfif', height: 50),
                        Text(
                          'Plastiques',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
        )
      
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedIconTheme: IconThemeData(color: Colors.red),
        unselectedIconTheme: IconThemeData(color: Colors.black),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.black),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sell, color: Colors.black),
            label: 'Annonces',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history, color: Colors.black),
            label: 'Historique',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings, color: Colors.black),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

}
