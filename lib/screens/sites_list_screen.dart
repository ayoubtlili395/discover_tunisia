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
    final list = sitesData.where((s) {
      final okNom = s.nom.toLowerCase().contains(query.toLowerCase());
      final okGov = gouvernorat == null || s.gouvernorat == gouvernorat;
      final okCat = categorie == null || s.categorie == categorie;
      return okNom && okGov && okCat;
    }).toList();
    list.sort((a, b) => a.nom.compareTo(b.nom));
    return list;
  }

  void reset() {
    setState(() {
      query = '';
      gouvernorat = null;
      categorie = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final gouvernorats = sitesData.map((s) => s.gouvernorat).toSet().toList()..sort();
    final categories = sitesData.map((s) => s.categorie).toSet().toList()..sort();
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
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('Tous'),
                    selected: categorie == null,
                    onSelected: (_) => setState(() => categorie = null),
                  ),
                ),
                for (final c in categories)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(c),
                      selected: categorie == c,
                      onSelected: (_) => setState(() => categorie = c),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DropdownButtonFormField<String>(
              value: gouvernorat,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Gouvernorat',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem<String>(value: null, child: Text('Tous')),
                ...gouvernorats.map(
                      (e) => DropdownMenuItem(value: e, child: Text(e)),
                ),
              ],
              onChanged: (v) => setState(() => gouvernorat = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text('${list.length} site(s)'),
          ),
          Expanded(
            child: list.isEmpty
                ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Aucun site trouvé.'),
                  TextButton(
                    onPressed: reset,
                    child: const Text('Réinitialiser les filtres'),
                  ),
                ],
              ),
            )
                : ListView(
              children: list.map((s) => SiteCard(site: s)).toList(),
            ),
          ),
        ],
      ),
    );
  }
}