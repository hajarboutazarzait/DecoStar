// lib/services/category_service.dart

import 'dart:convert'; // Pour décoder la réponse JSON
import 'package:http/http.dart' as http; // Importez le package http
import 'package:decostar/utils/app/modules/category/category_model.dart';

class CategoryService {
  final String? accessToken;
  final String baseUrl =  'http://localhost:8000/api/v1/categories/' ;

  CategoryService({this.accessToken});

  Future<List<Category>> getCategories() async {
    final url = Uri.parse('$baseUrl/categories');
    
    // Ajoutez des headers pour l'authentification si un accessToken est disponible
    Map<String, String> headers = {
      'Content-Type': 'application/json',
    };
    if (accessToken != null) {
      headers['Authorization'] = 'Bearer $accessToken';
    }

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        // La requête a réussi
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Category.fromJson(json)).toList();
      } else {
        // La requête a échoué avec un code d'erreur
        throw Exception('Failed to load categories with status code: ${response.statusCode}');
      }
    } catch (e) {
      // Gérer les erreurs de connexion ou de parsing
      throw Exception('Failed to load categories: $e');
    }
  }
}