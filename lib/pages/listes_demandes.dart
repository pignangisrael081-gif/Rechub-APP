import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/formulaire.dart';
import 'package:flutter_application_1/widgets/user_profile_card.dart';
import 'package:flutter_application_1/models/demande.dart';

class ListesDemandes extends StatefulWidget {
  const ListesDemandes({super.key});

  @override
  State<ListesDemandes> createState() => _ListesDemandesState();
}

class _ListesDemandesState extends State<ListesDemandes> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFD700),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.green),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Mes Demandes',
          style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
        ),
      ),
      body: listeDemandes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox, size: 64, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  Text(
                    'Aucune demande',
                    style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Remplissez le formulaire pour créer une demande',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: listeDemandes.length,
              itemBuilder: (context, index) {
                final demande = listeDemandes[index];
                return UserProfileCard(
                  nom: demande.nom,
                  prenom: demande.prenom,
                  email: demande.email,
                  addresse: demande.addresse,
                  contact: demande.contact,
                  onModifier: () {
                    _showModifierDialog(context, index, demande);
                  },
                  onSupprimer: () {
                    _showSupprimerDialog(context, index, demande.nom);
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const Formulaire()),
            (route) => false,
          );
        },
        backgroundColor: Colors.green,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _showModifierDialog(BuildContext context, int index, Demande demande) {
    final nomController = TextEditingController(text: demande.nom);
    final prenomController = TextEditingController(text: demande.prenom);
    final addresseController = TextEditingController(text: demande.addresse);
    final emailController = TextEditingController(text: demande.email);
    final contactController = TextEditingController(text: demande.contact);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Modifier la demande'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nomController,
                decoration: const InputDecoration(labelText: 'Nom'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: prenomController,
                decoration: const InputDecoration(labelText: 'Prénom'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: addresseController,
                decoration: const InputDecoration(labelText: 'Adresse'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: contactController,
                decoration: const InputDecoration(labelText: 'Contact'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                listeDemandes[index].nom = nomController.text;
                listeDemandes[index].prenom = prenomController.text;
                listeDemandes[index].addresse = addresseController.text;
                listeDemandes[index].email = emailController.text;
                listeDemandes[index].contact = contactController.text;
              });
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Demande modifiée avec succès'),
                  backgroundColor: Colors.blue,
                ),
              );
            },
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );
  }

  void _showSupprimerDialog(BuildContext context, int index, String nom) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Confirmer la suppression'),
        content: Text('Voulez-vous vraiment supprimer la demande de $nom?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                listeDemandes.removeAt(index);
              });
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Demande supprimée avec succès'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
