import 'package:flutter/material.dart';
import '../models/itineraire.dart';
import '../services/itineraries_service.dart';
import 'itinerary_detail_screen.dart';

class ItinerariesScreen extends StatelessWidget {
  const ItinerariesScreen({super.key});

  void nameDialog(BuildContext context, {Itineraire? existing}) {
    final controller = TextEditingController(text: existing?.nom ?? '');
    String? error;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(existing == null ? 'Nouvel itinéraire' : 'Renommer'),
              content: TextField(
                controller: controller,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Nom de l’itinéraire',
                  errorText: error,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Annuler'),
                ),
                FilledButton(
                  onPressed: () {
                    final nom = controller.text.trim();
                    if (nom.isEmpty) {
                      setState(() => error = 'Le nom est obligatoire');
                      return;
                    }
                    if (existing == null) {
                      itinerariesService.create(nom);
                    } else {
                      itinerariesService.rename(existing.id, nom);
                    }
                    Navigator.pop(context);
                  },
                  child: Text(existing == null ? 'Créer' : 'Enregistrer'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void confirmDelete(BuildContext context, Itineraire it) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Supprimer l’itinéraire ?'),
          content: Text('« ${it.nom} » sera supprimé définitivement.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () {
                itinerariesService.delete(it.id);
                Navigator.pop(context);
              },
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes itinéraires')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => nameDialog(context),
        child: const Icon(Icons.add),
      ),
      body: ListenableBuilder(
        listenable: itinerariesService,
        builder: (context, child) {
          final list = itinerariesService.list;

          if (list.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Aucun itinéraire.\nAppuyez sur + pour en créer un.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return ListView(
            children: list.map((it) {
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: const Icon(Icons.route),
                  title: Text(it.nom),
                  subtitle: Text('${it.siteIds.length} site(s)'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => nameDialog(context, existing: it),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => confirmDelete(context, it),
                      ),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ItineraryDetailScreen(itineraryId: it.id),
                      ),
                    );
                  },
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}