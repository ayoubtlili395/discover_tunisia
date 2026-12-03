class Itineraire {
  String id;
  String nom;
  List<String> siteIds;

  Itineraire({
    required this.id,
    required this.nom,
    List<String>? siteIds,
  }) : siteIds = siteIds ?? [];

  Map<String, dynamic> toJson() {
    return {'id': id, 'nom': nom, 'siteIds': siteIds};
  }

  factory Itineraire.fromJson(Map<String, dynamic> json) {
    return Itineraire(
      id: json['id'],
      nom: json['nom'],
      siteIds: List<String>.from(json['siteIds'] ?? []),
    );
  }
}