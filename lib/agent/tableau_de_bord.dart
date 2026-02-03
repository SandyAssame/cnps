import 'package:flutter/material.dart';

import 'liste_entreprises.dart';
import 'entreprises_suspectes.dart';
import 'historique_analyses.dart';
import 'generation_rapport.dart';

class TableauDeBord extends StatefulWidget {
  const TableauDeBord({super.key});

  @override
  State<TableauDeBord> createState() => _TableauDeBordState();
}

class _TableauDeBordState extends State<TableauDeBord> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const DashboardHome(), // Index 0 → Accueil / Tableau de bord
    const ListeEntreprises(),
    const EntreprisesSuspectes(),
    const GenerationRapport(),
    const HistoriqueAnalyses(),
  ];

  void _onPageSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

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
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              children: [
                _menuItem(0, Icons.dashboard, "Tableau de bord"),
                _menuItem(1, Icons.business, "Liste entreprises"),
                _menuItem(2, Icons.warning_amber, "Entreprises suspectes"),
                _menuItem(3, Icons.description, "Génération rapport"),
                _menuItem(4, Icons.history, "Historique analyses"),
              ],
            ),
          ),
          _buildLogout(),
        ],
      ),
    );
  }

  Widget _menuItem(int index, IconData icon, String label) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () => setState(() => _selectedIndex = index),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white.withOpacity(0.25) : null,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(width: 16),
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: const [
          Icon(Icons.shield, color: Colors.white, size: 32),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "CNPS",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Détection de fraudes",
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLogout() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red.shade700,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.logout, color: Colors.white),
        label: const Text("Déconnexion", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

// ────────────────────────────────────────────────
// PAGE TABLEAU DE BORD (ACCUEIL)
// ────────────────────────────────────────────────
class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Tableau de bord",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Vue générale de l’état du système",
            style: TextStyle(fontSize: 16, color: Colors.grey[700]),
          ),
          const SizedBox(height: 40),

          // Cartes indicateurs clés
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _StatCard(
                title: "Entreprises analysées",
                value: "248",
                color: Colors.blue,
                icon: Icons.business,
              ),
              _StatCard(
                title: "Entreprises suspectes",
                value: "37",
                color: Colors.orange,
                icon: Icons.warning_amber,
              ),
              _StatCard(
                title: "Analyses récentes",
                value: "12",
                color: Colors.green,
                icon: Icons.history,
              ),
            ],
          ),
          const SizedBox(height: 48),

          // Bouton Lancer analyse – très visible
          Center(
            child: SizedBox(
              width: 600,
              child: ElevatedButton.icon(
                onPressed: () => _showLaunchAnalysisDialog(context),
                icon: const Icon(Icons.play_circle_outline, size: 36),
                label: const Text(
                  "Lancer une nouvelle analyse automatique",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 40),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 6,
                ),
              ),
            ),
          ),
          const SizedBox(height: 56),

          // Accès rapides
          const Text(
            "Accès rapides",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 20),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 3.2,
            children: [
              _QuickAccessCard(
                title: "Liste entreprises",
                icon: Icons.business,
                color: Colors.indigo,
                onTap: () => (context.findAncestorStateOfType<_TableauDeBordState>())?._onPageSelected(1),
              ),
              _QuickAccessCard(
                title: "Entreprises suspectes",
                icon: Icons.warning_amber,
                color: Colors.orange,
                onTap: () => (context.findAncestorStateOfType<_TableauDeBordState>())?._onPageSelected(2),
              ),
              _QuickAccessCard(
                title: "Génération rapport",
                icon: Icons.description,
                color: Colors.purple,
                onTap: () => (context.findAncestorStateOfType<_TableauDeBordState>())?._onPageSelected(3),
              ),
              _QuickAccessCard(
                title: "Historique analyses",
                icon: Icons.history,
                color: Colors.teal,
                onTap: () => (context.findAncestorStateOfType<_TableauDeBordState>())?._onPageSelected(4),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showLaunchAnalysisDialog(BuildContext context) {
    final periodeController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Lancer une analyse"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Sélectionnez la période à analyser :"),
            const SizedBox(height: 16),
            TextField(
              controller: periodeController,
              decoration: InputDecoration(
                labelText: "Période (ex: Janvier - Mars 2026)",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: const Icon(Icons.date_range),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Le système extraira automatiquement les déclarations et historiques.",
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Annuler"),
          ),
          ElevatedButton(
            onPressed: () {
              final periode = periodeController.text.trim();
              Navigator.pop(ctx);
              if (periode.isNotEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Analyse lancée pour la période : $periode"),
                    backgroundColor: Colors.green,
                  ),
                );
                // TODO: ici → appel réel à l'analyse (API, Supabase, etc.)
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10B981)),
            child: const Text("Confirmer et lancer"),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 28),
                const SizedBox(width: 12),
                Text(title, style: TextStyle(color: Colors.grey[700], fontSize: 15)),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800, color: color),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAccessCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _QuickAccessCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.4)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(width: 16),
            Text(
              title,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: color.withOpacity(0.9),
              ),
            ),
          ],
        ),
      ),
    );
  }
}