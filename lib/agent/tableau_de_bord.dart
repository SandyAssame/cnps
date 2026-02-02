import 'package:flutter/material.dart';
import 'liste_entreprises.dart';
import 'entreprises_suspectes.dart';
import 'historique_analyses.dart';
import 'lancement_analyse.dart';
import 'generation_rapport.dart';
import 'validation_suspision_fraudes.dart';

class TableauDeBord extends StatefulWidget {
  const TableauDeBord({super.key});

  @override
  State<TableauDeBord> createState() => _TableauDeBordState();
}

class _TableauDeBordState extends State<TableauDeBord> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    ListeEntreprises(),
    EntreprisesSuspectes(),
    ValidationSuspisionFraudes(),
    LancementAnalyse(),
    HistoriqueAnalyses(),
    GenerationRapport(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Row(
        children: [
          _buildSidebar(),
          Expanded(child: _pages[_selectedIndex]),
        ],
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 260,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
        ),
      ),
      child: Column(
        children: [
          _buildHeader(),
          Expanded(child: _buildMenu()),
          _buildLogout(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: const [
          Icon(Icons.shield, color: Colors.white, size: 30),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("CNPS",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
              Text("Détection de fraudes",
                  style: TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMenu() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      children: [
        _menuItem(0, Icons.business, "Liste entreprises"),
        _menuItem(1, Icons.warning, "Entreprises suspectes"),
        _menuItem(2, Icons.verified_user, "Validation fraudes"),
        _menuItem(3, Icons.play_circle, "Lancer analyse"),
        _menuItem(4, Icons.history, "Historique"),
        _menuItem(5, Icons.description, "Génération rapport"),
      ],
    );
  }

  Widget _menuItem(int index, IconData icon, String label) {
    final selected = _selectedIndex == index;
    return InkWell(
      onTap: () => setState(() => _selectedIndex = index),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? Colors.white.withOpacity(0.2) : null,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 14),
            Text(label,
                style: TextStyle(
                    color: Colors.white,
                    fontWeight:
                    selected ? FontWeight.bold : FontWeight.normal)),
          ],
        ),
      ),
    );
  }

  Widget _buildLogout() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          minimumSize: const Size(double.infinity, 45),
        ),
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.logout),
        label: const Text("Déconnexion"),
      ),
    );
  }
}
