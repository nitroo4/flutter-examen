class Membre {
  final String id;
  final String tontineId;
  final String nom;
  final String? prenom;
  final String telephone;
  final String? email;
  final DateTime dateAdhesion;
  final String statut;
  final int? ordrePassage;

  Membre({
    required this.id,
    required this.tontineId,
    required this.nom,
    this.prenom,
    required this.telephone,
    this.email,
    required this.dateAdhesion,
    required this.statut,
    this.ordrePassage,
  });

  factory Membre.fromJson(Map<String, dynamic> json) => Membre(
        id: json['_id'] as String,
        tontineId: json['tontine'] is String ? json['tontine'] as String : json['tontine']['_id'] as String,
        nom: json['nom'] as String,
        prenom: json['prenom'] as String?,
        telephone: json['telephone'] as String,
        email: json['email'] as String?,
        dateAdhesion: DateTime.parse(json['dateAdhesion'] as String),
        statut: json['statut'] as String,
        ordrePassage: json['ordrePassage'] as int?,
      );

  String get nomComplet => [nom, prenom].where((e) => e != null && e!.isNotEmpty).join(' ');

  Map<String, dynamic> toJson() => {
        'tontine': tontineId,
        'nom': nom,
        'prenom': prenom,
        'telephone': telephone,
        'email': email,
        if (ordrePassage != null) 'ordrePassage': ordrePassage,
      };
}
