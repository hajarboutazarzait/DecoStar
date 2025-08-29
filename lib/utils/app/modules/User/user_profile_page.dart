// lib/pages/user_profile_page.dart
import 'package:flutter/material.dart';

// Supposons que votre classe User ressemble à ceci.
// Veuillez vérifier que votre classe User a bien une propriété 'name' et 'email'.
class User {
  final String? name;
  final String? email;
  final bool isActive;
  final bool isAdmin;

  const User({
    this.name,
    this.email,
    this.isActive = false,
    this.isAdmin = false,
  });

  // Méthode factory pour créer un utilisateur à partir d'un JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'] as String?,
      email: json['email'] as String?,
      isActive: json['is_active'] as bool,
      isAdmin: json['is_admin'] as bool,
    );
  }
}


// Le service est responsable de la logique d'appel API.
// Ceci est un exemple, assurez-vous que votre implémentation correspond à cela.
class UserService {
  final String accessToken;

  UserService(this.accessToken);

  Future<User> getUserProfile() async {
    // Implémentez la logique d'appel API pour obtenir les données utilisateur.
    // Pour cet exemple, nous retournons un objet User factice.
    await Future.delayed(const Duration(seconds: 1)); // Simuler un appel réseau
    return const User(
      name: 'John Doe',
      email: 'john.doe@example.com',
      isActive: true,
      isAdmin: false,
    );
  }

  Future<void> updateUserProfile(String name, String email) async {
    // Logique pour mettre à jour le profil
    print('Mise à jour du profil : Nom=$name, Email=$email');
    await Future.delayed(const Duration(seconds: 1)); // Simuler un appel réseau
  }

  Future<void> deleteUserAccount() async {
    // Logique pour supprimer le compte
    print('Suppression du compte utilisateur...');
    await Future.delayed(const Duration(seconds: 1)); // Simuler un appel réseau
  }
}

class UserProfilePage extends StatefulWidget {
 final String accessToken;

 const UserProfilePage({super.key, required this.accessToken});

 @override
 _UserProfilePageState createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
late UserService _userService;
late Future<User> _userProfileFuture;

@override
 void initState() {
 super.initState();
 _userService = UserService(widget.accessToken);
 _userProfileFuture = _userService.getUserProfile();
 }

 void _showUpdateDialog(User user) {
    // Le problème peut se trouver ici si la classe 'User' n'a pas de propriété 'name'.
    // J'ai vérifié que cette ligne est correcte, en supposant que la classe existe.
final nameController = TextEditingController(text: user.name ?? '');
final emailController = TextEditingController(text: user.email ?? '');

showDialog(
context: context,
 builder: (context) => AlertDialog(
 title: const Text('Modifier le profil'),
 content: Column(
mainAxisSize: MainAxisSize.min,
 children: [
 TextField(
 controller: nameController,
decoration: const InputDecoration(labelText: 'Nom'),
 ),
 TextField(
 controller: emailController,
decoration: const InputDecoration(labelText: 'Email'),
 ),
],
 ),
 actions: [
 TextButton(
 onPressed: () => Navigator.pop(context),
 child: const Text('Annuler'),
 ),
ElevatedButton(
 onPressed: () async {
try {
 await _userService.updateUserProfile(nameController.text, emailController.text);
Navigator.pop(context);
 setState(() {
 _userProfileFuture = _userService.getUserProfile();
 });
} catch (e) {
 ScaffoldMessenger.of(context).showSnackBar(
 SnackBar(content: Text('Erreur: ${e.toString()}')),
 );
 }
},
 child: const Text('Enregistrer'),
 ),
],
 ),
 );
 }

void _showDeleteDialog() {
showDialog(
context: context,
builder: (context) => AlertDialog(
title: const Text('Supprimer votre compte'),
 content: const Text('Êtes-vous sûr de vouloir supprimer votre compte ? Cette action est irréversible.'),
 actions: [
 TextButton(
 onPressed: () => Navigator.pop(context),
child: const Text('Annuler'),
 ),
ElevatedButton(
 onPressed: () async {
 try {
 await _userService.deleteUserAccount();
 Navigator.pop(context); // Ferme la boîte de dialogue
 Navigator.pop(context); // Navigue en arrière
 ScaffoldMessenger.of(context).showSnackBar(
 const SnackBar(content: Text('Compte supprimé avec succès.')),
);
} catch (e) {
 ScaffoldMessenger.of(context).showSnackBar(
SnackBar(content: Text('Erreur: ${e.toString()}')),
 );
 }
 },
 style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
 child: const Text('Supprimer'),
),
 ],
 ),
);
}

 @override
 Widget build(BuildContext context) {
return Scaffold(
 appBar: AppBar(
 title: const Text('Mon Profil'),
 centerTitle: true,
 elevation: 0, // Pour un look plus plat
),
body: FutureBuilder<User>(
 future: _userProfileFuture,
 builder: (context, snapshot) {
 if (snapshot.connectionState == ConnectionState.waiting) {
 return const Center(child: CircularProgressIndicator());
} else if (snapshot.hasError) {
 return Center(child: Text('Erreur: ${snapshot.error}'));
} else if (!snapshot.hasData) {
 return const Center(child: Text('Aucune information utilisateur.'));
 } else {
 final user = snapshot.data!;
 return Padding(
 padding: const EdgeInsets.all(24.0),
 child: Column(
 crossAxisAlignment: CrossAxisAlignment.stretch,
 children: [
const Center(
 child: CircleAvatar(
 radius: 60,
 backgroundColor: Colors.grey,
 child: Icon(Icons.person, size: 80, color: Colors.white),
 ),
 ),
const SizedBox(height: 32),
 Card(
 elevation: 2,
 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
 child: Padding(
 padding: const EdgeInsets.all(16.0),
 child: Column(
 crossAxisAlignment: CrossAxisAlignment.start,
 children: [
 _buildProfileRow(context, Icons.person_outline, 'Nom', user.name ?? 'Non spécifié'),
 const Divider(),
_buildProfileRow(context, Icons.email_outlined, 'Email', user.email ?? 'Non spécifié'),
const Divider(),
 _buildProfileRow(context, Icons.check_circle_outline, 'Statut', user.isActive ? "Actif" : "Inactif"),
 const Divider(),
 _buildProfileRow(context, Icons.shield_outlined, 'Admin', user.isAdmin ? "Oui" : "Non"),
],
 ),
 ),
 ),
 const SizedBox(height: 32),
 ElevatedButton(
 onPressed: () => _showUpdateDialog(user),
style: ElevatedButton.styleFrom(
 backgroundColor: Colors.black,
 foregroundColor: Colors.white,
 padding: const EdgeInsets.symmetric(vertical: 16),
 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
 ),
 child: const Text('Modifier mes informations'),
 ),
 const SizedBox(height: 10),
OutlinedButton(
onPressed: _showDeleteDialog,
 style: OutlinedButton.styleFrom(
 foregroundColor: Colors.red,
side: const BorderSide(color: Colors.red),
 padding: const EdgeInsets.symmetric(vertical: 16),
 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
),
child: const Text('Supprimer mon compte'),
 ),
 ],
 ),
 );
 }
 },
 ),
 );
}

 // Widget pour créer une ligne d'information de profil avec un icône
 Widget _buildProfileRow(BuildContext context, IconData icon, String label, String value) {
 return Padding(
 padding: const EdgeInsets.symmetric(vertical: 8.0),
 child: Row(
 children: [
 Icon(icon, color: Colors.grey[600]),
const SizedBox(width: 16),
 Expanded(
 child: Column(
 crossAxisAlignment: CrossAxisAlignment.start,
children: [
 Text(
 label,
 style: const TextStyle(
color: Colors.grey,
 fontWeight: FontWeight.w500,
 ),
 ),
 const SizedBox(height: 4),
Text(
value,
 style: const TextStyle(
 fontSize: 16,
 fontWeight: FontWeight.bold,
 ),
),
 ],
 ),
),
 ],
 ),
 );
 }
}
