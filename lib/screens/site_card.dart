import 'package:flutter/material.dart';
import '../models/site.dart';
import '../services/favorites_service.dart';
import 'site_detail_screen.dart';

IconData iconForCategory(String c) {
  if (c == 'Plage') return Icons.beach_access;
  if (c == 'Nature') return Icons.park;
  if (c == 'Culture') return Icons.theater_comedy;
  return Icons.account_balance;
}

class SiteCard extends StatelessWidget {
  final Site site;
  const SiteCard({super.key, required this.site});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: favoritesService,
      builder: (context, child) {
        final fav = favoritesService.isFavorite(site.id);
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: CircleAvatar(child: Icon(iconForCategory(site.categorie))),
            title: Text(site.nom),
            subtitle: Text('${site.gouvernorat} • ${site.categorie}'),
            trailing: IconButton(
              icon: Icon(
                fav ? Icons.favorite : Icons.favorite_border,
                color: fav ? Colors.red : null,
              ),
              onPressed: () => favoritesService.toggle(site.id),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SiteDetailScreen(site: site),
                ),
              );
            },
          ),
        );
      },
    );
  }
}