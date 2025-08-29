import 'package:flutter/material.dart';

class Paiementpage extends StatefulWidget {
  const Paiementpage({super.key});

  @override
  State<Paiementpage> createState() => _PayementPageState();
}

class _PayementPageState extends State<Paiementpage> {
  String? selectedPaymentMethod;
  String address = '';
  int articleCount = 10;
  double totalArticles = 1585.76;
  double shippingFee = 19238.13;
  double transactionFee = 622.73;

  double get totalHT => totalArticles + shippingFee;
  double get total => totalHT + transactionFee;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paiement'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Adresse
            ListTile(
              title: const Text('Adresse de livraison'),
              subtitle: Text(address.isEmpty ? 'Ajouter une adresse' : address),
              trailing: const Icon(Icons.edit),
              onTap: () async {
                final result = await showDialog<String>(
                  context: context,
                  builder: (_) => AddressDialog(initialAddress: address),
                );
                if (result != null) setState(() => address = result);
              },
            ),
            const Divider(),

            // Récapitulatif
            Text(
              'Livraison garantie d\'ici le 12 août',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildOrderSummary(),

            const Divider(),

            // Modes de paiement
            const Text("Mode de paiement", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            _buildPaymentOption("Carte bancaire", "Visa, MasterCard...", "card"),
            _buildPaymentOption("PayPal", "Connectez votre compte", "paypal"),
            _buildPaymentOption("Apple Pay", "Paiement mobile", "applepay"),
            _buildPaymentOption("T/T", "Paiement différé", "tt"),

            const Divider(),

            // Protections
            const Text("Protections", style: TextStyle(fontWeight: FontWeight.bold)),
            const ListTile(
              leading: Icon(Icons.local_shipping_outlined),
              title: Text("Garantie d'expédition dans les délais"),
              subtitle: Text("Expédition dans les 20 jours ou indemnité de 10%"),
            ),
            const ListTile(
              leading: Icon(Icons.lock_outline),
              title: Text("Paiements sécurisés"),
              subtitle: Text("Cryptage SSL et conformité PCI"),
            ),
            const ListTile(
              leading: Icon(Icons.replay_outlined),
              title: Text("Politique de remboursement"),
              subtitle: Text("En cas de défaut, non-expédition ou produit manquant"),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Total : USD ${total.toStringAsFixed(2)}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ElevatedButton(
              onPressed: () {
                if (address.isEmpty || selectedPaymentMethod == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Veuillez remplir toutes les informations.")),
                  );
                  return;
                }

                // TODO: Effectuer le paiement ici
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Paiement effectué avec succès !")),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text("Procéder au paiement"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String title, String subtitle, String value) {
    return RadioListTile<String>(
      title: Text(title),
      subtitle: Text(subtitle),
      value: value,
      groupValue: selectedPaymentMethod,
      onChanged: (val) => setState(() => selectedPaymentMethod = val),
    );
  }

  Widget _buildOrderSummary() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Total des articles: MAD ${totalArticles.toStringAsFixed(2)}"),
        Text("Frais d’expédition: MAD ${shippingFee.toStringAsFixed(2)}"),
        Text("Total HT: MAD ${totalHT.toStringAsFixed(2)}"),
        Text("Frais de transaction: MAD ${transactionFee.toStringAsFixed(2)}"),
        const SizedBox(height: 10),
        Text("Total: MAD ${total.toStringAsFixed(2)}", style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

// Boîte de dialogue pour l'adresse
class AddressDialog extends StatefulWidget {
  final String initialAddress;
  const AddressDialog({super.key, required this.initialAddress});

  @override
  State<AddressDialog> createState() => _AddressDialogState();
}

class _AddressDialogState extends State<AddressDialog> {
  late TextEditingController controller;

  @override
  void initState() {
    controller = TextEditingController(text: widget.initialAddress);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Entrer une adresse"),
      content: TextField(
        controller: controller,
        decoration: const InputDecoration(hintText: "Ex: 8 Bd Khouribga, Casablanca..."),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, controller.text),
          child: const Text("Valider"),
        ),
      ],
    );
  }
}
