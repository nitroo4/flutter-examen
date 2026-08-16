class Seance {
  final String id;
  final String tontineId;
  final int numeroSeance;
  final DateTime dateSeance;
  final String? beneficiaireId;
  final String statut;

  Seance({
    required this.id,
    required this.tontineId,
    required this.numeroSeance,
    required this.dateSeance,
    this.beneficiaireId,
    required this.statut,
  });

  factory Seance.fromJson(Map<String, dynamic> json) => Seance(
        id: json['_id'] as String,
        tontineId: json['tontine'] is String ? json['tontine'] as String : json['tontine']['_id'] as String,
        numeroSeance: json['numeroSeance'] as int,
        dateSeance: DateTime.parse(json['dateSeance'] as String),
        beneficiaireId: json['beneficiaire'] == null
            ? null
            : (json['beneficiaire'] is String ? json['beneficiaire'] as String : json['beneficiaire']['_id'] as String),
        statut: json['statut'] as String,
      );
}
