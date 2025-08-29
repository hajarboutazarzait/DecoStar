import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// Le modèle de données pour une Nouveauté (basé sur ton schéma Product)
class Nouveaute {
  final int id;
  final String name;
  final String description;
  final String imageUrl;
  final double price;

  Nouveaute({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.price,
  });

  // Factory pour créer un objet Nouveaute à partir d'un JSON
  factory Nouveaute.fromJson(Map<String, dynamic> json) {
    return Nouveaute(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String? ?? 'Pas de description',
      imageUrl: json['image_url'] as String? ?? '', // Gérer le cas où l'image_url est null
      price: (json['price'] as num).toDouble(),
    );
  }
}

class NouveautesPage extends StatefulWidget {
  const NouveautesPage({super.key});

  @override
  _NouveautesPageState createState() => _NouveautesPageState();
}

class _NouveautesPageState extends State<NouveautesPage> {
  late Future<List<Nouveaute>> _futureNouveautes;

  @override
  void initState() {
    super.initState();
    _futureNouveautes = _fetchNouveautes();
  }

  // Fonction pour récupérer les nouveautés depuis l'API FastAPI
  Future<List<Nouveaute>> _fetchNouveautes() async {
    // IMPORTANT : Remplacez 'http://192.168.1.10:8000' par l'adresse IP de votre machine et le port de votre serveur FastAPI.
    // Pour l'émulateur Android, 'http://10.0.2.2:8000' fonctionne souvent pour se connecter à localhost.
    const String apiUrl = 'http://localhost:8000/api/v1/products/';
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      // Si la requête est réussie (code 200)
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Nouveaute.fromJson(json)).toList();
    } else {
      // Gérer les erreurs (ex: 404, 500)
      throw Exception('Erreur de chargement des nouveautés : ${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nouveautés ✨'),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            _futureNouveautes = _fetchNouveautes();
          });
        },
        child: FutureBuilder<List<Nouveaute>>(
          future: _futureNouveautes,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              // Afficher un indicateur de chargement
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              // Afficher un message d'erreur
              return Center(child: Text('Erreur: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              // Afficher un message s'il n'y a pas de nouveautés
              return const Center(
                child: SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  child: Text(
                    'Aucune nouveauté pour le moment.',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
              );
            } else {
              // Afficher la liste des nouveautés
              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  Nouveaute nouveaute = snapshot.data![index];
                  return NouveauteCard(nouveaute: nouveaute);
                },
              );
            }
          },
        ),
      ),
    );
  }
}

// Widget pour afficher chaque nouveauté sous forme de carte
class NouveauteCard extends StatelessWidget {
  final Nouveaute nouveaute;

  const NouveauteCard({super.key, required this.nouveaute});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            child: nouveaute.imageUrl.isNotEmpty
                ? Image.network(
                    nouveaute.imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 200,
                    errorBuilder: (context, error, stackTrace) {
                      // Gérer l'erreur si l'image ne se charge pas
                      return const SizedBox(
                        height: 200,
                        child: Center(
                          child: Icon(Icons.broken_image, size: 80, color: Colors.grey),
                        ),
                      );
                    },
                  )
                : const SizedBox(
                    height: 200,
                    child: Center(
                      child: Icon(Icons.image_not_supported, size: 80, color: Colors.grey),
                    ),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nouveaute.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  nouveaute.description,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${nouveaute.price.toStringAsFixed(2)} €',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        // Action pour ajouter au panier
                      },
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text('Ajouter'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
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