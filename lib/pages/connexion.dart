import 'package:flutter/material.dart';

class Connexion extends StatefulWidget {
  const Connexion({super.key});

  @override
  State<Connexion> createState() => _ConnexionState();
}

class _ConnexionState extends State<Connexion> {
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Image.asset('asset/images/image.png', height: 70),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Bienvenue', style: TextStyle(fontSize: 20)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Connectez-vous pour acceder à votre espace'),
            ),

            SizedBox(
              width: 300,
              child: Form(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          enabledBorder: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person, color: Colors.green),
                          label: Text("Email ou téléphone"),
                          filled: true,
                          fillColor: Colors.transparent
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        obscureText: obscureText,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          enabledBorder: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.lock, color: Colors.green),
                          suffixIcon: IconButton(
                            icon: Icon(
                              obscureText
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                obscureText = !obscureText;
                              });
                            },
                          ),
                          label: Text("password"),
                        ),
                      ),
                    ),

                    Text(
                      "Mot de pass oublié ?",
                      style: TextStyle(color: Colors.green),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(
                            Colors.green,
                          ),
                          foregroundColor: WidgetStateProperty.all(
                            Colors.white,
                          ),
                          padding: WidgetStateProperty.all(
                            EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                          ),
                          textStyle: WidgetStateProperty.all(
                            TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                          shape: WidgetStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                        onPressed: () {
                          
                        },
                        child: Text("Se Connecter"),
                      ),
                    ),

                    Text("ou"),

                    Text("Pas encore de compte ? S'inscrire")
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
