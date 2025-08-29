import 'package:flutter/material.dart';

// Modèle de données statiques pour un produit
class ProduitStatique {
  final String nom;
  final String description;
  final String imageUrl;
  final double prix;

  ProduitStatique({
    required this.nom,
    required this.description,
    required this.imageUrl,
    required this.prix,
  });
}

class ProduitsStatiquesPage extends StatelessWidget {
  ProduitsStatiquesPage({super.key});

  // Liste de produits statiques
  final List<ProduitStatique> produits = [
    ProduitStatique(
      nom: "Chaussures de Sport V1",
      description: "Le confort et la performance pour vos entraînements quotidiens.",
      imageUrl: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=2670&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      prix: 89.99,
    ),
    ProduitStatique(
      nom: "Écouteurs sans fil Ultra",
      description: "Son haute fidélité avec réduction de bruit active pour une immersion totale.",
      imageUrl: "https://images.unsplash.com/photo-1546435770-a3e426ef1022?q=80&w=2672&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      prix: 149.99,
    ),
    ProduitStatique(
      nom: "Montre Connectée S2",
      description: "Suivez votre activité physique, votre sommeil et recevez vos notifications.",
      imageUrl: "https://images.unsplash.com/photo-1509048191085-f2d7f8774787?q=80&w=2671&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      prix: 199.50,
    ),
    ProduitStatique(
      nom: "Sac à dos Urbain",
      description: "Design minimaliste et compartiments intelligents pour un usage quotidien.",
      imageUrl: "https://images.unsplash.com/photo-1550973719-74d6f83b6329?q=80&w=2670&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      prix: 55.00,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produits', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue[800],
        elevation: 0,
      ),
      body: Container(
        color: Colors.grey[200],
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView.builder(
            itemCount: produits.length,
            itemBuilder: (context, index) {
              return ProduitCard(produit: produits[index]);
            },
          ),
        ),
      ),
    );
  }
}

class ProduitCard extends StatelessWidget {
  final ProduitStatique produit;

  const ProduitCard({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15.0)),
            child: Image.network(
              produit.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  height: 200,
                  child: Center(
                    child: Icon(Icons.broken_image, size: 80, color: Colors.grey),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  produit.nom,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  produit.description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${produit.prix.toStringAsFixed(2)} €',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.redAccent,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        // Action à déclencher au clic
                      },
                      icon: const Icon(Icons.shopping_cart, size: 20),
                      label: const Text('Ajouter au panier'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}