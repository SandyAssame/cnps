import 'package:cnps/agent/connexion_agent.dart';
import 'package:cnps/agent/tableau_de_bord.dart'; // ← importe ta page TableauDeBord ici
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation correcte de Firebase (c'est la ligne la plus importante)
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CNPS-ESPION',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB8E5F0),
        ),
        useMaterial3: true,
      ),
      // Routes nommées pour que pushReplacementNamed fonctionne
      initialRoute: '/',
      routes: {
        '/': (context) => const ConnexionAgent(),
        '/TableauDeBord': (context) => const TableauDeBord(),
      },
    );
  }
}