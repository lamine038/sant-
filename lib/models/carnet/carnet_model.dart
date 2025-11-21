class CarnetModel {
  final String id;
  final String title;
  final String lastUpdate; // ex: '12 Nov 2025'
  final String mamanId; // identifiant de la maman à qui appartient ce carnet
  final int numeroGrossesse; // 1 = 1ère grossesse, 2 = 2ème, etc.
  final String statut; // 'en_cours' ou 'termine'

  const CarnetModel({
    required this.id,
    required this.title,
    required this.lastUpdate,
    required this.mamanId,
    required this.numeroGrossesse,
    required this.statut,
  });

  factory CarnetModel.fromJson(Map<String, dynamic> json) {
    return CarnetModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      lastUpdate: json['lastUpdate'] ?? '',
      mamanId: json['mamanId']?.toString() ?? '',
      numeroGrossesse: json['numeroGrossesse'] is int
          ? json['numeroGrossesse'] as int
          : int.tryParse(json['numeroGrossesse']?.toString() ?? '1') ?? 1,
      statut: json['statut'] ?? 'en_cours',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'lastUpdate': lastUpdate,
      'mamanId': mamanId,
      'numeroGrossesse': numeroGrossesse,
      'statut': statut,
    };
  }

  CarnetModel copyWith({
    String? id,
    String? title,
    String? lastUpdate,
    String? mamanId,
    int? numeroGrossesse,
    String? statut,
  }) {
    return CarnetModel(
      id: id ?? this.id,
      title: title ?? this.title,
      lastUpdate: lastUpdate ?? this.lastUpdate,
      mamanId: mamanId ?? this.mamanId,
      numeroGrossesse: numeroGrossesse ?? this.numeroGrossesse,
      statut: statut ?? this.statut,
    );
  }
}


