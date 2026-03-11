class Demande {
  String nom;
  String prenom;
  String addresse;
  String email;
  String contact;

  Demande({
    required this.nom,
    required this.prenom,
    required this.addresse,
    required this.email,
    required this.contact,
  });
}

// Liste globale pour stocker les demandes
List<Demande> listeDemandes = [];
