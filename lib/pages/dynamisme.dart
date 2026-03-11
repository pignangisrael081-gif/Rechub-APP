import 'package:flutter/material.dart';

class Dynamisme extends StatefulWidget {
  const Dynamisme({super.key});

  @override
  State<Dynamisme> createState() => _DynamismeState();
}

class _DynamismeState extends State<Dynamisme> {
  int nombre = 0;
  String sexe = "";
  // pour que la page charge avec une valeur de 90 au debut
  @override
  void initState() {
    nombre = 90;
    super.initState();
  }

  // pour que la page se detruise et libere les ressources quand on quitte la page
  @override
  void dispose() {
    super.dispose();
  }
 @override
  Widget build(BuildContext context) {

    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(title: Text("Dynamisme")),
      body: Center(
        // on peut faire des conditions pour afficher des widgets differents selon la taille de l'ecran
        child: width>700?
            // Text("$nombre", style: TextStyle(fontSize: 50))
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,

              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      sexe = "Femme";
                    });
                    // print("premier bouton");
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width / 2 - 40,
                    height: 50,
                    padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: sexe == "Femme" ? Colors.green : Colors.transparent,
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Text("Femme", style: TextStyle(color: sexe == "Femme" ? Colors.white : Colors.black)),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      sexe = "Homme";
                    });
                    // print("deuxieme bouton");
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width / 2 - 40,
                    height: 50,
                    padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                    alignment: Alignment.center,
                   
                    decoration: BoxDecoration(
                      color: sexe == "Homme" ? Colors.blue : Colors.transparent,
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(9),
                    ),
                     child: Text("Homme", style: TextStyle(color: sexe == "Homme" ? Colors.white : Colors.black,)
                     )
                  ),
                ),
              ],
            ): Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      sexe = "Femme";
                    });
                    // print("premier bouton");
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width / 2 - 40,
                    height: 50,
                    padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: sexe == "Femme" ? Colors.green : Colors.transparent,
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Text("Femme", style: TextStyle(color: sexe == "Femme" ? Colors.white : Colors.black)),
                  ),
                ),
                SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      sexe = "Homme";
                    });
                    // print("deuxieme bouton");
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width / 2 - 40,
                    height: 50,
                    padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: sexe == "Homme" ? Colors.blue : Colors.transparent,
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(9),
                    ),
                     child: Text("Homme", style: TextStyle(color: sexe == "Homme" ? Colors.white : Colors.black,)
                     )
                  ),
                ),
              ],

            )
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // setState est une fonction qui permet de mettre a jour l'etat de la page et de redessiner la page avec les nouvelles valeurs
          setState(() {
            nombre++;
          });
          // print(nombre);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
