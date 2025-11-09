class Auteur {
  // L'ID Firestore est un String, souvent appelé 'uid' ou 'docId'
  final String? id;
  final String? nom;
  final String? prenoms;
  final String? email;

  Auteur({this.id, this.nom, this.prenoms, this.email});

  // Méthode pour créer un Auteur à partir d'un document Firestore
  factory Auteur.fromMap(Map<String, dynamic> map, String id) {
    return Auteur(
      id: id, // L'ID est passé séparément par la boucle de lecture Firestore
      nom: map['nom'] as String?,
      prenoms: map['prenoms'] as String?,
      email: map['email'] as String?,
    );
  }

  // Méthode pour convertir l'objet Dart en format JSON pour l'écriture dans Firestore
  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'prenoms': prenoms,
      'email': email,
      // L'ID n'est généralement pas stocké DANS le document,
      // car il est déjà la clé du document (id) dans la collection.
    };
  }
}
