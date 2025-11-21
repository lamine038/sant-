import 'package:flutter/material.dart';
import 'package:esante/models/carnet/carnet_model.dart';
import 'package:esante/pages/detail_carnet.dart';

class Carnet extends StatelessWidget {
  const Carnet({super.key});

  @override
  Widget build(BuildContext context) {
    // On simule ici une seule maman (id "m1") avec plusieurs grossesses,
    // donc plusieurs carnets pour la même personne.
    final List<CarnetModel> carnets = const [
      CarnetModel(
        id: '1',
        title: 'Carnet grossesse n°1',
        lastUpdate: 'Dernière mise à jour : 12 Nov 2025',
        mamanId: 'm1',
        numeroGrossesse: 1,
        statut: 'en_cours',
      ),
      CarnetModel(
        id: '2',
        title: 'Carnet grossesse n°2',
        lastUpdate: 'Dernière mise à jour : 08 Nov 2023',
        mamanId: 'm1',
        numeroGrossesse: 2,
        statut: 'termine',
      ),
      CarnetModel(
        id: '3',
        title: 'Carnet grossesse n°3',
        lastUpdate: 'Dernière mise à jour : 02 Nov 2021',
        mamanId: 'm1',
        numeroGrossesse: 3,
        statut: 'termine',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'Mes carnets',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 34,
            fontFamily: 'Inter',
          ),
        ),
        backgroundColor: const Color(0xFF1AAA42),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: carnets.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final carnet = carnets[index];
          return Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: Color(0xFF0A7A33),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.book_rounded,
                  color: Colors.white,
                ),
              ),
              title: Text(
                carnet.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${carnet.lastUpdate}\nGrossesse n°${carnet.numeroGrossesse}',
                    style: const TextStyle(fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  _StatutBadge(statut: carnet.statut),
                ],
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailCarnet(carnet: carnet),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _StatutBadge extends StatelessWidget {
  final String statut; // 'en_cours' ou 'termine'

  const _StatutBadge({required this.statut});

  @override
  Widget build(BuildContext context) {
    final bool estEnCours = statut == 'en_cours';
    final Color bgColor = estEnCours ? const Color(0xFFE3F2FD) : const Color(0xFFE8F5E9);
    final Color textColor = estEnCours ? const Color(0xFF1565C0) : const Color(0xFF2E7D32);
    final String label = estEnCours ? 'En cours' : 'Terminé (ancienne grossesse)';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}