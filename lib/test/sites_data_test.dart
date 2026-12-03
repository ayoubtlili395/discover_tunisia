import 'package:flutter_test/flutter_test.dart';
import 'package:discover_tunisia/data/sites_data.dart';

void main() {
  test('le catalogue n est pas vide', () {
    expect(sitesData.isNotEmpty, true);
  });

  test('les identifiants sont uniques', () {
    final ids = sitesData.map((s) => s.id).toSet();
    expect(ids.length, sitesData.length);
  });

  test('les coordonnées sont en Tunisie', () {
    for (final s in sitesData) {
      expect(s.latitude > 30 && s.latitude < 38, true, reason: s.nom);
      expect(s.longitude > 7 && s.longitude < 12, true, reason: s.nom);
    }
  });

  test('chaque site a une source et une description', () {
    for (final s in sitesData) {
      expect(s.source.isNotEmpty, true, reason: s.nom);
      expect(s.description.isNotEmpty, true, reason: s.nom);
    }
  });

  test('le catalogue contient plusieurs catégories et gouvernorats', () {
    final categories = sitesData.map((s) => s.categorie).toSet();
    final gouvernorats = sitesData.map((s) => s.gouvernorat).toSet();
    expect(categories.length >= 3, true);
    expect(gouvernorats.length >= 5, true);
  });
}