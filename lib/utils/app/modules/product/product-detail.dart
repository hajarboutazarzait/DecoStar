import 'package:flutter/material.dart';
import 'package:decostar/utils/Colors.dart';
import 'package:decostar/utils/app/components/text_components.dart';
import 'package:decostar/utils/app/modules/panier/controller.dart';

class ProductDetailPage extends StatefulWidget {
  final String name;
  final String image;
  final String price;
  final String reference;

  const ProductDetailPage({
    super.key,
    required this.name,
    required this.image,
    required this.price,
    required this.reference,
  });

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int quantity = 1;

  final List<Map<String, String>> similarProducts = [
    {
      "name": "Produit A",
      "image": "assets/images/2.jpeg",
    },
    {
      "name": "Produit B",
      "image": "assets/images/3.jpeg",
    },
    {
      "name": "Produit C",
      "image": "assets/images/1.jpeg",
    },
    {
      "name": "Produit D",
      "image": "assets/images/1.jpeg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextComponent(text: widget.name),
        backgroundColor: Colors.white,
        foregroundColor: mainColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: AssetImage(widget.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Nom
            TextComponent(
              text: widget.name,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),

            const SizedBox(height: 10),

            // Référence
            TextComponent(
              text: widget.reference,
              color: Colors.grey,
            ),

            const SizedBox(height: 10),

            // Prix
            TextComponent(
              text: "${widget.price} DH",
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: mainColor,
            ),

            const SizedBox(height: 20),

            // Quantité
            Row(
              children: [
                const TextComponent(
                  text: "Quantité :",
                  fontWeight: FontWeight.w500,
                ),
                const SizedBox(width: 20),
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (quantity > 1) quantity--;
                    });
                  },
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                TextComponent(text: "$quantity"),
                IconButton(
                  onPressed: () {
                    setState(() {
                      quantity++;
                    });
                  },
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Description
            const TextComponent(
              text:
              "Voici la description du produit. Tu peux personnaliser ce texte pour chaque article depuis ton backend ou fichier de données.",
              color: Colors.black87,
            ),

            const SizedBox(height: 30),

            // Bouton Ajouter au panier
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: mainColor,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  // Ajouter au panier
                  Controller.addToCart({
                    'title': widget.name,
                    'price': double.tryParse(widget.price) ?? 0,
                    'quantity': quantity,
                    'image': widget.image,
                  });

                  // Message de confirmation
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('$quantity x ${widget.name} ajouté(s) au panier'),
                      backgroundColor: mainColor,
                    ),
                  );
                },
                child: const Text(
                  "Ajouter au panier",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Produits similaires
            const TextComponent(
              text: "Produits similaires",
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 140,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: similarProducts.length,
                separatorBuilder: (_, __) => const SizedBox(width: 15),
                itemBuilder: (context, index) {
                  final product = similarProducts[index];
                  return GestureDetector(
                    onTap: () {
                      // Naviguer vers un autre produit
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                              image: AssetImage(product["image"]!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        SizedBox(
                          width: 100,
                          child: TextComponent(
                            text: product["name"]!,
                            fontSize: 14,
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
