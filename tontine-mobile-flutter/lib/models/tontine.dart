class Tontine {
  final String id;
  final String nom;
  final String? description;
  final String devise;
  final double montantCotisation;
  final String frequence;
  final DateTime dateDebut;
  final DateTime? dateFin;
  final String statut;

  Tontine({
    required this.id,
    required this.nom,
    this.description,
    required this.devise,
    required this.montantCotisation,
    required this.frequence,
    required this.dateDebut,
    this.dateFin,
    required this.statut,
  });

  factory Tontine.fromJson(Map<String, dynamic> json) => Tontine(
        id: json['_id'] as String,
        nom: json['nom'] as String,
        description: json['description'] as String?,
        devise: json['devise'] as String? ?? 'MGA',
        montantCotisation: (json['montantCotisation'] as num).toDouble(),
        frequence: json['frequence'] as String,
        dateDebut: DateTime.parse(json['dateDebut'] as String),
        dateFin: json['dateFin'] != null ? DateTime.parse(json['dateFin'] as String) : null,
        statut: json['statut'] as String,
      );

  Map<String, dynamic> toJson() => {
        'nom': nom,
        'description': description,
        'devise': devise,
        'montantCotisation': montantCotisation,
        'frequence': frequence,
        'dateDebut': dateDebut.toIso8601String(),
        if (dateFin != null) 'dateFin': dateFin!.toIso8601String(),
      };
}
