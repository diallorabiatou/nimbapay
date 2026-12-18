import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Mon application nimbapay")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.credit_card, size: 80),
              const SizedBox(height: 20),
              const Text("Solde : 5500 000 GNF"),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => print("Envoyer de l argent"),
                child: const Text("Envoyer"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}