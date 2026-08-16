class User {
  final String id;
  final String nom;
  final String? prenom;
  final String email;
  final String? telephone;
  final String role;

  User({
    required this.id,
    required this.nom,
    this.prenom,
    required this.email,
    this.telephone,
    required this.role,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['_id'] as String,
        nom: json['nom'] as String,
        prenom: json['prenom'] as String?,
        email: json['email'] as String,
        telephone: json['telephone'] as String?,
        role: json['role'] as String? ?? 'membre',
      );

  String get nomComplet => [nom, prenom].where((e) => e != null && e!.isNotEmpty).join(' ');
}
