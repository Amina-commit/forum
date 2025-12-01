import 'package:flutter/material.dart';
import '../api/user_api.dart';
import '../model/user_model.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});
  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
// Future contenant la liste des messages (chargés depuis l’API)
  late Future<List<UserModel>> futureUsers;
  @override
  void initState() {
    super.initState();
// Appel de l'API dès l'ouverture de l'écran
    //futureUsers = UserApi().fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
// Barre supérieure de la page
      appBar: AppBar(
        title: const Text('Utilisateurs'),
      ),
// FutureBuilder permet d’afficher du contenu une fois la Future terminée
      body: FutureBuilder<List<UserModel>>(
        future: futureUsers,
// builder = fonction appelée à chaque changement d’état du Future
        builder: (context, snapshot) {
// 1. Affichage d’un loader pendant le chargement
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
// 2. Affichage d’un message d’erreur si l'API échoue
          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }
// 3. Cas où aucune donnée n'est retournée
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucun utilsateur trouvé.'));
          }
// Liste des messages une fois chargés
          final users = snapshot.data!;
// 4. Affichage de la liste sous forme de ListView
          return ListView.builder(
            itemCount: users.length, // nombre de messages
            itemBuilder: (context, index) {
              final user = users[index]; // message courant
              String lesRoles = user.roles.toString();
              lesRoles = lesRoles.replaceAll('[ROLE_USER]', 'Utilisateur');
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                color: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
// Affichage de la date formatée manuellement
// padLeft permet de compléter une chaîne de caractères à gauche avec un caractèrechoisi. (ici un 0 pour rester sur 2 caractères)

                      const SizedBox(height: 6),
                      Text(
                        user.email,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        lesRoles,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[800],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "${user.userFirstName} ${user.userLastName}",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      Text(
                        "${user.logindAt.day.toString().padLeft(2, '0')}/"
                        "${user.logindAt.month.toString().padLeft(2, '0')}/"
                        "${user.logindAt.year} "
                        "à "
                        "${user.logindAt.hour.toString().padLeft(2, '0')}:"
                        "${user.logindAt.minute.toString().padLeft(2, '0')}",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
