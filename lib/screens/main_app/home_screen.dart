import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Footy Match - Accueil'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              GoRouter.of(context).go('/profile');
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Bienvenue
                    Text(
                      'Bonjour, Footballeur ! ⚽',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Trouve ou organise un match près de chez toi',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 30),

                    // Carte rapide d'action
                    Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          children: [
                            Icon(
                              Icons.sports_soccer,
                              size: 60,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'Matchs à proximité',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              '3 matchs disponibles dans un rayon de 5km',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () {
                                GoRouter.of(context).go('/map');
                              },
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(double.infinity, 50),
                              ),
                              child: const Text('Voir les matchs'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Actions rapides
                    Text(
                      'Actions rapides',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        _buildActionButton(
                          context,
                          icon: Icons.add,
                          label: 'Créer\nun match',
                          color: Colors.green,
                          onTap: () {},
                        ),
                        const SizedBox(width: 15),
                        _buildActionButton(
                          context,
                          icon: Icons.search,
                          label: 'Rejoindre\nun match',
                          color: Colors.blue,
                          onTap: () {},
                        ),
                        const SizedBox(width: 15),
                        _buildActionButton(
                          context,
                          icon: Icons.map,
                          label: 'Voir la\ncarte',
                          color: Colors.orange,
                          onTap: () {
                            GoRouter.of(context).go('/map');
                          },
                        ),
                        const SizedBox(width: 15),
                        _buildActionButton(
                          context,
                          icon: Icons.stadium,
                          label: 'Terrains\nproches',
                          color: Colors.purple,
                          onTap: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Prochains matchs
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Tes prochains matchs',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            TextButton(
                              onPressed: () {
                                GoRouter.of(context).go('/matches');
                              },
                              child: const Text('Voir tout'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        _buildMatchCard(
                          context,
                          'Match amical',
                          'Aujourd\'hui, 18:00',
                          'Stade de la Ville',
                          '5v5',
                        ),
                        _buildMatchCard(
                          context,
                          'Tournoi local',
                          'Demain, 15:00',
                          'Terrain Central',
                          '7v7',
                        ),
                        _buildMatchCard(
                          context,
                          'Entraînement',
                          'Samedi, 10:00',
                          'Complexe Sportif',
                          'Entraînement',
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Icon(icon, size: 30, color: color),
              const SizedBox(height: 10),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMatchCard(BuildContext context,
    String title, String date, String location, String type) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.sports_soccer,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('📍 $location'),
            Text('⏰ $date'),
          ],
        ),
        trailing: Chip(
          label: Text(type),
          backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
        ),
      ),
    );
  }
}