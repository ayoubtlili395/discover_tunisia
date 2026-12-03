import 'package:flutter/material.dart';
import '../data/sites_data.dart';
import '../models/site.dart';
import '../services/itineraries_service.dart';
import 'site_card.dart';

class ItineraryDetailScreen extends StatelessWidget {
  final String itineraryId;
  const ItineraryDetailScreen({super.key, required this.itineraryId});

  void pickSite(BuildContext context, List<String> alreadyIn) {
    final available = sitesData.where((s) => !alreadyIn.contains(s.id)).toList();

    showModalBottomSheet(
      context: context,
      builder: (sheetContext) {
        if (available.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Text('Tous les sites sont déjà dans cet itinéraire.'),
          );
        }
        return ListView(
          children: available.map((s) {
            return ListTile(
              leading: Icon(iconForCategory(s.categorie)),
              title: Text(s.nom),
              subtitle: Text(s.gouvernorat),
              onTap: () {
                itinerariesService.addSite(itineraryId, s.id);
                Navigator.pop(sheetContext);
              },
            );
          }).toList(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: itinerariesService,
      builder: (context, child) {
        final it = itinerariesService.find(itineraryId);

        if (it == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Itinéraire introuvable.')),
          );
        }

        final sites = <Site>[];
        for (final id in it.siteIds) {
          for (final s in sitesData) {
            if (s.id == id) sites.add(s);
          }
        }

        return Scaffold(
          appBar: AppBar(title: Text(it.nom)),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => pickSite(context, it.siteIds),
            icon: const Icon(Icons.add_location_alt),
            label: const Text('Ajouter un site'),
          ),
          body: sites.isEmpty
              ? const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Aucun site dans cet itinéraire.\nAppuyez sur « Ajouter un site ».',
                textAlign: TextAlign.center,
              ),
            ),
          )
              : ReorderableListView(
            padding: const EdgeInsets.only(bottom: 90),
            onReorder: (oldIndex, newIndex) {
              itinerariesService.reorder(it.id, oldIndex, newIndex);
            },
            children: [
              for (int i = 0; i < sites.length; i++)
                ListTile(
                  key: ValueKey(sites[i].id),
                  leading: CircleAvatar(child: Text('${i + 1}')),
                  title: Text(sites[i].nom),
                  subtitle: Text(sites[i].gouvernorat),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () =>
                        itinerariesService.removeSite(it.id, sites[i].id),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}