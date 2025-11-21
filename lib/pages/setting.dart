import 'package:flutter/material.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text('Paramètres',style: TextStyle(color: Colors.white,fontSize: 34,fontWeight: FontWeight.bold),),
        backgroundColor: const Color(0xFF1AAA42),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Compte',
            style: TextStyle(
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
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('Informations personnelles'),
                  subtitle: const Text('Nom, prénom, date de naissance...'),
                  onTap: () {
                    // TODO: Naviguer vers les infos personnelles
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.lock_outline),
                  title: const Text('Changer le mot de passe'),
                  onTap: () {
                    // TODO: Naviguer vers changement mot de passe
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Préférences',
            style: TextStyle(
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
                SwitchListTile(
                  secondary: const Icon(Icons.notifications_active_outlined),
                  title: const Text('Notifications'),
                  subtitle: const Text('Recevoir les notifications importantes'),
                  value: true,
                  onChanged: (value) {
                    // TODO: Activer / désactiver les notifications
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: const Text('Mode sombre'),
                  value: false,
                  onChanged: (value) {
                    // TODO: Gérer le thème sombre
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Application',
            style: TextStyle(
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
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: const Text('Politique de confidentialité'),
                  onTap: () {
                    // TODO: Ouvrir la page de politique
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: const Text('Conditions d\'utilisation'),
                  onTap: () {
                    // TODO: Ouvrir les conditions
                  },
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('Version de l’application'),
                  subtitle: Text('v1.0.0'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          Center(
            child: TextButton.icon(
              onPressed: () {
                // TODO: Déconnexion
              },
              icon: const Icon(Icons.logout, color: Colors.red),
              label: const Text(
                'Se déconnecter',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}