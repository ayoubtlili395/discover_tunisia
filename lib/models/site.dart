class Site {
  final String id;
  final String nom;
  final String description;
  final String gouvernorat;
  final String categorie;
  final double latitude;
  final double longitude;
  final String image;
  final String source;

  const Site({
    required this.id,
    required this.nom,
    required this.description,
    required this.gouvernorat,
    required this.categorie,
    required this.latitude,
    required this.longitude,
    this.image = '',
    this.source = '',
  });
}