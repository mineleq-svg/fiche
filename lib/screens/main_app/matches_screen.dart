import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes matchs'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => GoRouter.of(context).go('/home'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {},
            tooltip: 'Créer un match',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Matchs à venir
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Matchs à venir',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  _buildMatchItem(
                    'Match amical - 5v5',
                    'Aujourd\'hui, 18:00',
                    'Stade Municipal',
                    Icons.sports_soccer,
                  ),
                  _buildMatchItem(
                    'Tournoi du week-end',
                    'Samedi, 15:00',
                    'Complexe Sportif',
                    Icons.emoji_events,
                  ),
                  _buildMatchItem(
                    'Entraînement libre',
                    'Dimanche, 10:00',
                    'Terrain Central',
                    Icons.fitness_center,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Matchs passés
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Matchs passés',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  _buildMatchItem(
                    'Match amical',
                    '05/12/2023',
                    'Victoire 3-2',
                    Icons.check_circle,
                    color: Colors.green,
                  ),
                  _buildMatchItem(
                    'Tournoi local',
                    '28/11/2023',
                    'Demi-finale',
                    Icons.emoji_events,
                    color: Colors.orange,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildMatchItem(String title, String date, String info, IconData icon, {Color color = Colors.blue}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: TextStyle(color: Colors.grey[600]),
                ),
                Text(
                  info,
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.grey[400]),
        ],
      ),
    );
  }
}