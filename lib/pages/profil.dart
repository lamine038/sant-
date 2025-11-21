import 'package:flutter/material.dart';
import 'package:esante/models/users/maman_model.dart';

class Profil extends StatelessWidget {
  const Profil({super.key});

  @override
  Widget build(BuildContext context) {
    // Exemple de maman connectée (statique pour l’instant)
    const maman = MamanModel(
      id: '1',
      nom: 'Diop',
      prenom: 'Awa',
      email: 'awa.diop@example.com',
      telephone: '+221 77 123 45 67',
      adresse: 'Dakar, Yoff',
      dateNaissance: '12/03/1992',
      nombreEnfants: 3,
    );

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 80,
        automaticallyImplyLeading: false,
        title: const Text('Mon profil',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 34,fontFamily: 'Inter'),
        ),
        backgroundColor: const Color(0xFF1AAA42),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
            CircleAvatar(
              radius: 40,
              backgroundColor: const Color(0xFF0A7A33).withOpacity(0.1),
              child: const Icon(
                Icons.person,
                size: 34,
                color: Color(0xFF0A7A33),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              maman.nomComplet,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${maman.nombreEnfants} enfants',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
              ),
            ),

            const SizedBox(height: 24),

            _ProfilSection(
              title: 'Informations personnelles',
              children: [
                _ProfilTile(
                  icon: Icons.cake_outlined,
                  label: 'Date de naissance',
                  value: maman.dateNaissance,
                ),
                _ProfilTile(
                  icon: Icons.place_outlined,
                  label: 'Adresse',
                  value: maman.adresse,
                ),
              ],
            ),

            const SizedBox(height: 16),

            _ProfilSection(
              title: 'Contact',
              children: [
                _ProfilTile(
                  icon: Icons.phone_outlined,
                  label: 'Téléphone',
                  value: maman.telephone,
                ),
                _ProfilTile(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: maman.email,
                ),
              ],
            ),

            const SizedBox(height: 16),

            _ProfilSection(
              title: 'Compte',
              children: const [
                _ProfilTile(
                  icon: Icons.lock_outline,
                  label: 'Sécurité',
                  value: 'Changer le mot de passe',
                  showChevron: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfilSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _ProfilSection({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              for (int i = 0; i < children.length; i++) ...[
                if (i != 0) const Divider(height: 1),
                children[i],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfilTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool showChevron;

  const _ProfilTile({
    required this.icon,
    required this.label,
    required this.value,
    this.showChevron = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF0A7A33)),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        value,
        style: const TextStyle(fontSize: 13),
      ),
      trailing: showChevron ? const Icon(Icons.chevron_right) : null,
      onTap: showChevron
          ? () {
              // TODO: Naviguer vers changement mot de passe
            }
          : null,
    );
  }
}