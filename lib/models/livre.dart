class Livre {
  final String? id; // L'ID du document Livre
  final String? libelle;
  final String? description;
  final int? nbPage;
  final String? image;

  // Clés étrangères : désormais des String pour référencer les IDs des documents Firestore
  final String? categorieId;
  final String? auteurId;

  Livre({
    this.id,
    this.libelle,
    this.description,
    this.nbPage,
    this.image,
    this.auteurId,
    this.categorieId,
  });

  // Méthode pour créer un Livre à partir d'un document Firestore
  factory Livre.fromMap(Map<String, dynamic> map, String id) {
    return Livre(
      id: id,
      libelle: map['libelle'] as String?,
      description: map['description'] as String?,
      // Assurez-vous que le type est bien int si c'est ce que vous attendez
      nbPage: map['nbPage'] as int?,
      image: map['image'] as String?,

      // Récupération des IDs de référence (String)
      auteurId: map['auteurId'] as String?,
      categorieId: map['categorieId'] as String?,
    );
  }

  // Méthode pour convertir l'objet Dart en format JSON pour l'écriture
  Map<String, dynamic> toJson() {
    return {
      'libelle': libelle,
      'description': description,
      'nbPage': nbPage,
      'image': image,

      // Enregistrement des IDs de référence
      'auteurId': auteurId,
      'categorieId': categorieId,
    };
  }
}
