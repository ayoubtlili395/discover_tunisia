import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/site.dart';
import '../services/favorites_service.dart';
import 'site_card.dart';

class SiteDetailScreen extends StatelessWidget {
  final Site site;
  const SiteDetailScreen({super.key, required this.site});

  Future<void> openMap(BuildContext context) async {
    final url = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=${site.latitude},${site.longitude}');
    final ok = await launchUrl(url, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Impossible d’ouvrir la carte.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(site.nom),
        actions: [
          ListenableBuilder(
            listenable: favoritesService,
            builder: (context, child) {
              final fav = favoritesService.isFavorite(site.id);
              return IconButton(
                icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
                onPressed: () => favoritesService.toggle(site.id),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 50,
              child: Icon(iconForCategory(site.categorie), size: 50),
            ),
          ),
          const SizedBox(height: 16),
          Text(site.nom, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text('${site.gouvernorat} • ${site.categorie}'),
          const SizedBox(height: 12),
          Text(site.description),
          const SizedBox(height: 12),
          Text('Coordonnées : ${site.latitude}, ${site.longitude}'),
          Text('Source : ${site.source}'),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => openMap(context),
            icon: const Icon(Icons.map),
            label: const Text('Voir sur la carte'),
          ),
        ],
      ),
    );
  }
}