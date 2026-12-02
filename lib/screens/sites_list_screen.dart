import 'package:flutter/material.dart';
import '../data/sites_data.dart';
import '../models/site.dart';
import 'site_card.dart';

class SitesListScreen extends StatefulWidget {
  const SitesListScreen({super.key});

  @override
  State<SitesListScreen> createState() => _SitesListScreenState();
}

class _SitesListScreenState extends State<SitesListScreen> {
  String query = '';
  String? gouvernorat;
  String? categorie;

  List<Site> get results {
    return sitesData.where((s) {
      final okNom = s.nom.toLowerCase().contains(query.toLowerCase());
      final okGov = gouvernorat == null || s.gouvernorat == gouvernorat;
      final okCat = categorie == null || s.categorie == categorie;
      return okNom && okGov && okCat;
    }).toList();
  }

  Widget dropdown(String label, List<String> items, String? value,
      Function(String?) onChanged) {
    return DropdownButtonFormField<String>(
      value: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: [
        const DropdownMenuItem<String>(value: null, child: Text('Tous')),
        ...items.map((e) => DropdownMenuItem(value: e, child: Text(e))),
      ],
      onChanged: (v) => onChanged(v),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gouvernorats = sitesData.map((s) => s.gouvernorat).toSet().toList();
    final categories = sitesData.map((s) => s.categorie).toSet().toList();
    gouvernorats.sort();
    categories.sort();
    final list = results;

    return Scaffold(
      appBar: AppBar(title: const Text('Discover Tunisia')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Rechercher un site...',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => query = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(
                  child: dropdown('Gouvernorat', gouvernorats, gouvernorat,
                          (v) => setState(() => gouvernorat = v)),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: dropdown('Catégorie', categories, categorie,
                          (v) => setState(() => categorie = v)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('Aucun site trouvé.'))
                : ListView(
              children: list.map((s) => SiteCard(site: s)).toList(),
            ),
          ),
        ],
      ),
    );
  }
}