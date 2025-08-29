import 'package:decostar/utils/app/modules/paiement/PaiementPage.dart';
import 'package:decostar/utils/app/modules/panier/controller.dart';
import 'package:flutter/material.dart';
// chemin selon ton projet

class Panieer extends StatefulWidget {
  const Panieer({super.key});

  @override
  State<Panieer> createState() => _PanieerState();
}

class _PanieerState extends State<Panieer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Panier'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Controller.cartItems.isEmpty
          ? const Center(child: Text('Votre panier est vide.'))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: Controller.cartItems.length,
              itemBuilder: (context, index) {
                final item = Controller.cartItems[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: item['image'] != null
                        ? Image.asset(item['image'], width: 50, height: 50, fit: BoxFit.cover)
                        : const Icon(Icons.image_not_supported),
                    title: Text(item['title']),
                    subtitle: Text(
                      'Prix: ${item['price']} DH\nQuantité: ${item['quantity']}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          Controller.removeFromCart(index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Total: ${Controller.getTotalPrice().toStringAsFixed(2)} DH',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context,MaterialPageRoute(builder: (context) => Paiementpage(),));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),

                  child: const Text(
                    'Passer la commande',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
