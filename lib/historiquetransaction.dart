
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class Transaction {
  String libelle;
  String montant;
  String type;
  IconData icone;

  Transaction({
    required this.libelle,
    required this.montant,
    required this.type,
    required this.icone,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),
      home: const AccueilPage(),
    );
  }
}

class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  List<Transaction> transactions = [
    Transaction(
      libelle: 'Salaire',
      montant: '2500000 GNF',
      type: 'entree',
      icone: Icons.account_balance_wallet,
    ),

    Transaction(
      libelle: 'Nourriture',
      montant: '150000 GNF',
      type: 'sortie',
      icone: Icons.shopping_cart,
    ),

    Transaction(
      libelle: 'Transfert reçu',
      montant: '500000 GNF',
      type: 'entree',
      icone: Icons.money,
    ),

    Transaction(
      libelle: 'Transport',
      montant: '50000 GNF',
      type: 'sortie',
      icone: Icons.directions_bus,
    ),

    Transaction(
      libelle: 'Vente de produit',
      montant: '300000 GNF',
      type: 'entree',
      icone: Icons.store,
    ),

    Transaction(
      libelle: 'Électricité',
      montant: '100000 GNF',
      type: 'sortie',
      icone: Icons.electric_bolt,
    ),
  ];

  int indexSelectionne = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes transactions'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: transactions.length,

        itemBuilder: (context, index) {

          var transaction = transactions[index];
          bool entree = transaction.type == 'entree';

          return Card(
            child: ListTile(
              leading: Icon(
                transaction.icone,
                color: entree ? Colors.green : Colors.red,
              ),
              title: Text(transaction.libelle),
              trailing: Text(
                '${entree ? '+' : '-'}${transaction.montant}',
                style: TextStyle(
                  color: entree ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: indexSelectionne,

        onDestinationSelected: (index) {
          setState(() {
            indexSelectionne = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),

          NavigationDestination(
            icon: Icon(Icons.history),
            label: 'Historique',
          ),
        ],
      ),
    );
  }
}
