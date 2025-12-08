import 'package:flutter/material.dart';

class Connexion extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Connexion'),
      ),
      body: ConnexionForm(),
    );
  }
}

class ConnexionForm extends StatefulWidget {
  @override
  _ConnexionFormState createState() => _ConnexionFormState();
}

class _ConnexionFormState extends State<ConnexionForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submitForm() {
// Vérifie si toutes les validations des champs du formulaire sont correctes
    if (_formKey.currentState!.validate()) {
// Si la validation est réussie, on affiche une boîte de dialogue de confirmation
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Formulaire soumis'),
          content: Text('Bonjour, ${_nameController.text}!'),
          actions: [
            TextButton(
              child: const Text('OK'),
              onPressed: () =>
                  Navigator.of(context).pop(), // Ferme la boîte de dialogue
            ),
          ],
        ),
      );
    }
  }

  void _showConfirmationDialog() {
    showDialog(
      context: context, // Le contexte du widget actuel
      barrierDismissible:
          false, // Empêche la fermeture en cliquant à l’extérieur
      builder: (context) => AlertDialog(
// Titre de la boîte de dialogue
        title: const Text('Confirmation'),
// Contenu principal de la boîte (texte d’explication)
        content:
            const Text('Êtes-vous sûr de vouloir soumettre le formulaire ?'),
// Liste des actions (boutons)
        actions: [
// Bouton "Annuler"
          TextButton(
            child: const Text('Annuler'),
            onPressed: () {
// Ferme simplement la boîte sans rien faire
              Navigator.of(context).pop();
            },
          ),
// Bouton "Confirmer"
          ElevatedButton(
            child: const Text('Confirmer'),
            onPressed: () {
// Exécute une action avant de fermer
              _submitForm(); // Appelle votre méthode de validation
              Navigator.of(context).pop(); // Ferme la boîte
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
// Texte affiché au-dessus du champ quand il est vide ou en focus
                labelText: 'Email',
// Définit un cadre autour du champ de saisie
                border:
                    OutlineInputBorder(), // Style du texte d’erreur (couleur, taille, etc.)
                errorStyle: TextStyle(
                  color: Color.fromARGB(255, 196, 43, 160),
                ),
// Style appliqué à la bordure lorsque le champ est en erreur (sans focus)
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 196, 43, 160),
                  ),
                ),
// Style appliqué à la bordure lorsque le champ est en erreur et en focus
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 196, 43, 160),
                  ),
                ),
              ),
              validator: (value) {
// Vérifie si le champ est vide
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer votre email'; // Message d’erreur affiché sous le champ
                }

// Si aucune erreur, on retourne null → la validation réussit
                return null;
              },
            ),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
// Texte affiché au-dessus du champ quand il est vide ou en focus
                labelText: 'Password',
// Définit un cadre autour du champ de saisie
                border:
                    OutlineInputBorder(), // Style du texte d’erreur (couleur, taille, etc.)
                errorStyle: TextStyle(
                  color: Color.fromARGB(255, 196, 43, 160),
                ),
// Style appliqué à la bordure lorsque le champ est en erreur (sans focus)
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 196, 43, 160),
                  ),
                ),
// Style appliqué à la bordure lorsque le champ est en erreur et en focus
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 196, 43, 160),
                  ),
                ),
              ),
              validator: (value) {
// Vérifie si le champ est vide
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer votre mot de passe'; // Message d’erreur affiché sous le champ
                }
// Vérifie que le texte ne contient que des lettres et des espaces
                //else if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
                //return 'Veuillez n\'utiliser que des lettres'; // Autre message d’erreur
                //}
// Si aucune erreur, on retourne null → la validation réussit
                return null;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitForm,
              child: const Text('Soumettre'),
            ),
          ],
        ),
      ),
    );
  }
}
