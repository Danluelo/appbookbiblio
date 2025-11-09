class Categorie {
  final String? id;
  final String? libelle;

  Categorie({this.id, this.libelle});

  // Méthode pour créer une Catégorie à partir d'un document Firestore
  factory Categorie.fromMap(Map<String, dynamic> map, String id) {
    return Categorie(id: id, libelle: map['libelle'] as String?);
  }

  // Méthode pour convertir l'objet Dart en format JSON pour l'écriture
  Map<String, dynamic> toJson() {
    return {'libelle': libelle};
  }
}
