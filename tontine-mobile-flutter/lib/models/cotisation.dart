class Cotisation {
  final String id;
  final String tontineId;
  final String seanceId;
  final String membreId;
  final String? membreNom;
  final double montantDu;
  final DateTime dateEcheance;
  final String statut; // en_attente | payee | partielle | en_retard

  Cotisation({
    required this.id,
    required this.tontineId,
    required this.seanceId,
    required this.membreId,
    this.membreNom,
    required this.montantDu,
    required this.dateEcheance,
    required this.statut,
  });

  factory Cotisation.fromJson(Map<String, dynamic> json) {
    final membre = json['membre'];
    return Cotisation(
      id: json['_id'] as String,
      tontineId: json['tontine'] is String ? json['tontine'] as String : json['tontine']['_id'] as String,
      seanceId: json['seance'] is String ? json['seance'] as String : json['seance']['_id'] as String,
      membreId: membre is String ? membre : membre['_id'] as String,
      membreNom: membre is Map ? [membre['nom'], membre['prenom']].where((e) => e != null).join(' ') : null,
      montantDu: (json['montantDu'] as num).toDouble(),
      dateEcheance: DateTime.parse(json['dateEcheance'] as String),
      statut: json['statut'] as String,
    );
  }
}
