import 'package:flutter/material.dart';

class ItinerariesScreen extends StatelessWidget {
  const ItinerariesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes itinéraires')),
      body: const Center(child: Text('Aucun itinéraire.')),
    );
  }
}