class MamanModel {
  final String id;
  final String nom;
  final String prenom;
  final String email;
  final String telephone;
  final String adresse;
  final String dateNaissance;
  final int nombreEnfants;

  const MamanModel({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.email,
    required this.telephone,
    required this.adresse,
    required this.dateNaissance,
    required this.nombreEnfants,
  });

  String get nomComplet => '$prenom $nom';

  factory MamanModel.fromJson(Map<String, dynamic> json) {
    return MamanModel(
      id: json['id']?.toString() ?? '',
      nom: json['nom'] ?? '',
      prenom: json['prenom'] ?? '',
      email: json['email'] ?? '',
      telephone: json['telephone'] ?? '',
      adresse: json['adresse'] ?? '',
      dateNaissance: json['dateNaissance'] ?? '',
      nombreEnfants: json['nombreEnfants'] is int
          ? json['nombreEnfants'] as int
          : int.tryParse(json['nombreEnfants']?.toString() ?? '0') ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'telephone': telephone,
      'adresse': adresse,
      'dateNaissance': dateNaissance,
      'nombreEnfants': nombreEnfants,
    };
  }

  MamanModel copyWith({
    String? id,
    String? nom,
    String? prenom,
    String? email,
    String? telephone,
    String? adresse,
    String? dateNaissance,
    int? nombreEnfants,
  }) {
    return MamanModel(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      prenom: prenom ?? this.prenom,
      email: email ?? this.email,
      telephone: telephone ?? this.telephone,
      adresse: adresse ?? this.adresse,
      dateNaissance: dateNaissance ?? this.dateNaissance,
      nombreEnfants: nombreEnfants ?? this.nombreEnfants,
    );
  }
}


