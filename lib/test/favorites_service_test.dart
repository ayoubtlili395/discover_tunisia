import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:discover_tunisia/services/favorites_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('ajouter puis retirer un favori', () async {
    final service = FavoritesService();
    await service.toggle('s1');
    expect(service.isFavorite('s1'), true);
    await service.toggle('s1');
    expect(service.isFavorite('s1'), false);
  });

  test('les favoris sont conservés après rechargement', () async {
    final service = FavoritesService();
    await service.toggle('s2');

    final autre = FavoritesService();
    await autre.load();
    expect(autre.isFavorite('s2'), true);
  });
}