import 'package:flutter/material.dart';
import '../data/sites_data.dart';
import '../services/favorites_service.dart';
import 'site_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes favoris')),
      body: ListenableBuilder(
        listenable: favoritesService,
        builder: (context, child) {
          final favs = sitesData
              .where((s) => favoritesService.isFavorite(s.id))
              .toList();

          if (favs.isEmpty) {
            return const Center(child: Text('Aucun favori pour le moment.'));
          }

          return ListView(
            children: favs.map((s) => SiteCard(site: s)).toList(),
          );
        },
      ),
    );
  }
}