import 'package:flutter/material.dart';
import '../widgets/mind_node.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> nodes = ['Ideia Central'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MindMapIt')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() => nodes.add('Novo Nó'));
        },
        child: const Icon(Icons.add),
      ),
      body: Center(
        child: Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: WrapAlignment.center,
          children: nodes
              .map((text) => MindNode(
                    text: text,
                    onDelete: () => setState(() => nodes.remove(text)),
                  ))
              .toList(),
        ),
      ),
    );
  }
}
