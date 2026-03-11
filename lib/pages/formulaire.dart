import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/listes_demandes.dart';
import 'package:flutter_application_1/models/demande.dart';

class Formulaire extends StatefulWidget {
  const Formulaire({super.key});

  @override
  State<Formulaire> createState() => _FormulaireState();
}

class _FormulaireState extends State<Formulaire> {
  String nom = "";
  // pour recuperer les valeurs des champs de texte, on utilise des TextEditingController
  final nomControlleur = TextEditingController();
  final prenomControlleur = TextEditingController();
  final addresseControlleur = TextEditingController();
  final emailControlleur = TextEditingController();
  final contactControlleur = TextEditingController();

  // Pour la validation des champs de texte, on peut utiliser une clé de formulaire
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Formulaire")),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            // Text("votre nom"),=> si on souhaite ajouter un label au dessus du Textformfield
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                //
                controller: nomControlleur,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Veuillez entrer votre nom";
                  } else
                    return null;
                },
                decoration: InputDecoration(
                  floatingLabelBehavior: FloatingLabelBehavior
                      .always, // pour que le label soit toujours visible
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(),
                  label: Text("Votre nom"),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: prenomControlleur,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Veuillez entrer votre prénom";
                  } else
                    return null;
                },
                decoration: InputDecoration(
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(),
                  label: Text("votre prenom"),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: addresseControlleur,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Veuillez entrer votre addresse";
                  } else
                    return null;
                },
                decoration: InputDecoration(
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(),
                  label: Text("addresse"),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: emailControlleur,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Veuillez entrer votre email";
                  } else
                    return null;
                },
                decoration: InputDecoration(
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(),
                  label: Text("votre email"),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: contactControlleur,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Veuillez entrer votre contact";
                  } else
                    return null;
                },
                decoration: InputDecoration(
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(),
                  label: Text("votre contact"),
                ),
              ),
            ),
            ElevatedButton(
              style: ButtonStyle(),
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  // Créer une nouvelle demande et l'ajouter à la liste globale
                  Demande nouvelleDemande = Demande(
                    nom: nomControlleur.text,
                    prenom: prenomControlleur.text,
                    addresse: addresseControlleur.text,
                    email: emailControlleur.text,
                    contact: contactControlleur.text,
                  );
                  listeDemandes.add(nouvelleDemande);

                  // Naviguer vers la page des listes de demandes
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ListesDemandes(),
                    ),
                  );
                }
              },
              child: Text("Soumettre"),
            ),
          ],
        ),
      ),
    );
  }
}
