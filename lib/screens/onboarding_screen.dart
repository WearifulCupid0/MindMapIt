import 'package:flutter/material.dart';
import 'policy_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.psychology, size: 80, color: Color(0xFF7C3AED)),
            const SizedBox(height: 20),
            const Text(
              'Crie mapas mentais simples e intuitivos',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              'Organize suas ideias com praticidade. Sem login, sem distrações.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PolicyScreen()),
                );
              },
              child: const Text('Começar'),
            ),
          ],
        ),
      ),
    );
  }
}
