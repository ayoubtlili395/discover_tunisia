import 'package:flutter/material.dart';
import '../models/site.dart';
import '../services/itineraries_service.dart';

class AddToItineraryButton extends StatelessWidget {
  final Site site;
  const AddToItineraryButton({super.key, required this.site});

  void openSheet(BuildContext context) {
    final messenger = ScaffoldMessenger.of(context);

    showModalBottomSheet(
      context: context,
      builder: (sheetContext) {
        final list = itinerariesService.list;

        if (list.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Text('Créez d’abord un itinéraire dans l’onglet Itinéraires.'),
          );
        }

        return ListView(
          children: list.map((it) {
            return ListTile(
              leading: const Icon(Icons.route),
              title: Text(it.nom),
              subtitle: Text('${it.siteIds.length} site(s)'),
              onTap: () async {
                final added = await itinerariesService.addSite(it.id, site.id);
                if (sheetContext.mounted) Navigator.pop(sheetContext);
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(
                      added ? 'Ajouté à ${it.nom}' : 'Déjà dans ${it.nom}',
                    ),
                  ),
                );
              },
            );
          }).toList(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () => openSheet(context),
      icon: const Icon(Icons.add_road),
      label: const Text('Ajouter à un itinéraire'),
    );
  }
}