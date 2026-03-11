import 'package:flutter/material.dart';

class UserProfileCard extends StatelessWidget {
  final String nom;
  final String prenom;
  final String email;
  final String addresse;
  final String contact;
  final VoidCallback onModifier;
  final VoidCallback onSupprimer;

  const UserProfileCard({
    super.key,
    required this.nom,
    required this.prenom,
    required this.email,
    required this.addresse,
    required this.contact,
    required this.onModifier,
    required this.onSupprimer,
  });

  // Fonction pour obtenir les initiales du nom
  String _getInitials(String nom, String prenom) {
    String initialNom = nom.isNotEmpty ? nom[0].toUpperCase() : '';
    String initialPrenom = prenom.isNotEmpty ? prenom[0].toUpperCase() : '';
    return '$initialNom$initialPrenom';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4, // Ombre légère
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16), // Coins arrondis
      ),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Première ligne: Avatar + Nom/Email/Adresse
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar circulaire avec les initiales
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.green.shade100,
                  child: Text(
                    _getInitials(nom, prenom),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade700,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Informations à droite
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nom en gras
                      Text(
                        '$nom $prenom',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Email
                      Row(
                        children: [
                          Icon(
                            Icons.email,
                            size: 16,
                            color: Colors.grey.shade600,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              email,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      // Adresse
                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            size: 16,
                            color: Colors.grey.shade600,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              addresse,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            // Boutons Modifier et Supprimer
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onModifier,
                    icon: const Icon(Icons.edit, size: 18),
                    label: const Text('Modifier'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue,
                      side: const BorderSide(color: Colors.blue),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onSupprimer,
                    icon: const Icon(Icons.delete, size: 18),
                    label: const Text('Supprimer'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
