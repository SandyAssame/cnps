import 'package:flutter/material.dart';

class EntreprisesSuspectes extends StatefulWidget {
  const EntreprisesSuspectes({super.key});

  @override
  State<EntreprisesSuspectes> createState() => _EntreprisesSuspectesState();
}

class _EntreprisesSuspectesState extends State<EntreprisesSuspectes> {
  // Données fictives pour la démo
  final List<Map<String, dynamic>> _suspicions = [
    {
      'nom': 'ABC Commerce',
      'numero': 'CNP-2024-015',
      'risque': 'Élevé',
      'motif': 'Déclarations incohérentes',
      'date': '28/01/2025',
      'employes': 15,
    },
    {
      'nom': 'Services Rapides SARL',
      'numero': 'CNP-2024-022',
      'risque': 'Moyen',
      'motif': 'Cotisations irrégulières',
      'date': '26/01/2025',
      'employes': 8,
    },
    {
      'nom': 'Global Trade SA',
      'numero': 'CNP-2024-033',
      'risque': 'Élevé',
      'motif': 'Sous-déclaration suspectée',
      'date': '25/01/2025',
      'employes': 42,
    },
    {
      'nom': 'Distribution Express',
      'numero': 'CNP-2024-041',
      'risque': 'Faible',
      'motif': 'Retards de paiement répétés',
      'date': '24/01/2025',
      'employes': 12,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Entreprises suspectes",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E293B),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête avec alerte
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFEF4444), Color(0xFFF87171)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFEF4444).withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.warning_amber,
                    color: Colors.white,
                    size: 40,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Cas suspects détectés",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "${_suspicions.length} cas à examiner",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Filtres par niveau de risque
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('Tous', true),
                  const SizedBox(width: 8),
                  _buildFilterChip('Risque élevé', false,
                      color: const Color(0xFFEF4444)),
                  const SizedBox(width: 8),
                  _buildFilterChip('Risque moyen', false,
                      color: const Color(0xFFF59E0B)),
                  const SizedBox(width: 8),
                  _buildFilterChip('Risque faible', false,
                      color: const Color(0xFF10B981)),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Liste des entreprises suspectes
            Expanded(
              child: ListView.builder(
                itemCount: _suspicions.length,
                itemBuilder: (context, index) {
                  final suspicion = _suspicions[index];
                  return _buildSuspicionCard(suspicion);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool selected, {Color? color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: selected
            ? (color ?? const Color(0xFF3B82F6))
            : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: selected
              ? (color ?? const Color(0xFF3B82F6))
              : Colors.grey.shade300,
          width: 1,
        ),
        boxShadow: selected
            ? [
          BoxShadow(
            color: (color ?? const Color(0xFF3B82F6)).withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ]
            : [],
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.white : const Color(0xFF64748B),
          fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _buildSuspicionCard(Map<String, dynamic> suspicion) {
    Color risqueColor;
    switch (suspicion['risque']) {
      case 'Élevé':
        risqueColor = const Color(0xFFEF4444);
        break;
      case 'Moyen':
        risqueColor = const Color(0xFFF59E0B);
        break;
      default:
        risqueColor = const Color(0xFF10B981);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: risqueColor.withOpacity(0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            // Navigation vers détails
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: risqueColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.business,
                        color: risqueColor,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            suspicion['nom'],
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1E293B),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${suspicion['numero']} • ${suspicion['employes']} employés",
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: risqueColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 14,
                            color: risqueColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            suspicion['risque'],
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: risqueColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        size: 16,
                        color: Color(0xFF64748B),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          suspicion['motif'],
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Détecté le ${suspicion['date']}",
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.arrow_forward,
                        size: 14,
                      ),
                      label: const Text("Examiner"),
                      style: TextButton.styleFrom(
                        foregroundColor: risqueColor,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
