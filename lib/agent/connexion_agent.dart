import 'package:flutter/material.dart';

class ConnexionAgent extends StatefulWidget {
  const ConnexionAgent({super.key});

  @override
  State<ConnexionAgent> createState() => _ConnexionAgentState();
}

class _ConnexionAgentState extends State<ConnexionAgent> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Variable pour masquer/afficher le mot de passe
  bool _obscurePassword = true;

  // Indicateur de chargement pendant la connexion
  bool _isLoading = false;

  // Instance du client Supabase pour l'authentification
  //final supabase = Supabase.instance.client;

  /// Méthode privée pour gérer la connexion de l'utilisateur
  /// Effectue l'authentification et redirige selon le rôle


  /// Affiche un message d'erreur à l'utilisateur
  ///
  /// Paramètre :
  /// - message : Le message d'erreur à afficher
  void _showError(String message) {
    // Vérifie que le widget est encore monté
    if (!mounted) return;

    // Affiche le message d'erreur dans une Snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.grey[900],
      ),
    );
  }

  @override
  /// Libère les ressources utilisées par les contrôleurs
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  /// Construit l'interface utilisateur de la page de connexion
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB8E5F0),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              // Espacement autour du conteneur principal
              padding: const EdgeInsets.all(24),
              child: Container(
                // Contrainte de largeur maximale pour une meilleure présentation
                constraints: const BoxConstraints(maxWidth: 450),
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  color: Colors.white.withOpacity(0.95),
                  child: Padding(
                    // Espacement intérieur du conteneur
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Icône de connexion
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            Icons.login_rounded,
                            size: 32,
                            color: Color(0xFF2D3748),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Titre de la page
                        const Text(
                          'Se Connecter à CNPS-ESPION',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Sous-titre
                        const Text(
                          'Entrer vos coordonnées et Consulter de nouvelles informations',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Champ de saisie pour l'email
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              hintText: 'Email',
                              prefixIcon: Icon(
                                Icons.email_outlined,
                                color: Colors.black54,
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 16,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Champ de saisie pour le mot de passe
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            decoration: InputDecoration(
                              hintText: 'Mot de passe',
                              prefixIcon: Icon(
                                Icons.lock_outline,
                                color: Colors.black54,
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: Colors.black54,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 16,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Bouton de connexion
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                           onPressed: () {
                           },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2D2D2D),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: _isLoading
                                ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                                : const Text(
                              'Connexion',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}