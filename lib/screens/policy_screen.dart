import 'package:flutter/material.dart';
import 'home_screen.dart';

class PolicyScreen extends StatelessWidget {
  const PolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Política e Consentimento')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Expanded(
              child: SingleChildScrollView(
                child: Text(
                  'Ao continuar, você concorda com os princípios de privacidade e LGPD. '
                  'Nenhum dado pessoal é coletado. Suas criações são salvas apenas no seu dispositivo.',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            FilledButton.icon(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );
              },
              icon: const Icon(Icons.check),
              label: const Text('Aceitar e continuar'),
            ),
          ],
        ),
      ),
    );
  }
}
