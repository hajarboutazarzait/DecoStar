// lib/services/user_service.dart
import 'dart:convert';
import 'package:decostar/utils/app/modules/User/user_profile_page.dart';
import 'package:http/http.dart' as http;
 // Assurez-vous que ce modèle est bien défini

const String _baseUrl = 'http://10.0.2.2:8000/api/v1/users/me';

class UserService {
  final String accessToken;

  UserService(this.accessToken);

  Map<String, String> get _headers => {
    'Authorization': 'Bearer $accessToken',
    'Content-Type': 'application/json',
  };

  // Récupère les informations de l'utilisateur actuel
  Future<User> getUserProfile() async {
    final response = await http.get(Uri.parse(_baseUrl), headers: _headers);

    if (response.statusCode == 200) {
      return User.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load user profile');
    }
  }

  // Met à jour les informations de l'utilisateur
  Future<User> updateUserProfile(String newName, String newEmail) async {
    final response = await http.put(
      Uri.parse(_baseUrl),
      headers: _headers,
      body: jsonEncode({'name': newName, 'email': newEmail}),
    );

    if (response.statusCode == 200) {
      return User.fromJson(jsonDecode(response.body));
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['detail']);
    }
  }

  // Supprime le compte de l'utilisateur
  Future<void> deleteUserAccount() async {
    final response = await http.delete(Uri.parse(_baseUrl), headers: _headers);

    if (response.statusCode != 200) {
      final error = jsonDecode(response.body);
      throw Exception(error['detail']);
    }
  }
}