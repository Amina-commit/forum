class UserModel {
// Identifiant unique du message
  final int id;
// Titre du message
  final String email;
// Contenu du message
  final List<dynamic> roles;
// Date et heure de publication du message
  final DateTime logindAt;

// Nom de l’auteur du message
  final String userLastName;
// Prénom de l’auteur du message
  final String userFirstName;
// Identifiant du message parent s’il s’agit d’une réponse (peut être null)
// Constructeur principal : permet de créer un objet MessageModel
  UserModel(
      {required this.id,
      required this.userLastName,
      required this.userFirstName,
      required this.email,
      required this.logindAt,
      required this.roles});
// Méthode usine (factory) permettant de créer un MessageModel
// à partir d’une structure JSON reçue depuis l’API
  factory UserModel.fromJson(Map<String, dynamic> json) {
// Récupère l’objet "user" dans le JSON, ou un objet vide si absent

    return UserModel(
// Récupère l'id du message, ou 0 si non fourni
      id: json['id'] ?? 0,
// Récupère le titre dans la clé API 'titre'
      email: json['email'] ?? '',
// Récupère le contenu dans la clé API 'contenu'
      roles: json['roles'],
// Convertit la chaîne 'datePoste' en objet DateTime
      logindAt: DateTime.parse(json['dateInscription']),

// Récupère le nom de l'auteur
      userLastName: json['nom'] ?? '',
// Récupère le prénom de l'auteur
      userFirstName: json['prenom'] ?? '',
// Si "parent" existe :
// - on extrait son @id (ex : "/forum/api/messages/8")
// - on récupère la dernière valeur : "8"
// - et on le convertit en entier
// Sin
    );
  }
}
