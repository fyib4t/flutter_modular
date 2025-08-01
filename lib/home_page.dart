import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Modular.to.pushNamed('/counter'),
              child: const Text('Go to Counter'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Modular.to.pushNamed('/todo'),
              child: const Text('Go to Todo'),
            ),
          ],
        ),
      ),
    );
  }
}