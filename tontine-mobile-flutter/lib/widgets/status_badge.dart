import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

/// Petite pastille colorée pour afficher un statut (payee, en_retard, ouvert, etc.)
class StatusBadge extends StatelessWidget {
  final String statut;
  const StatusBadge({super.key, required this.statut});

  Color get _color {
    switch (statut) {
      case 'payee':
      case 'regularise':
      case 'active':
        return AppColors.success;
      case 'en_retard':
      case 'ouvert':
        return AppColors.danger;
      case 'partielle':
        return AppColors.warning;
      default:
        return AppColors.textSecondary;
    }
  }

  String get _label {
    switch (statut) {
      case 'en_attente':
        return 'En attente';
      case 'payee':
        return 'Payée';
      case 'partielle':
        return 'Partielle';
      case 'en_retard':
        return 'En retard';
      case 'ouvert':
        return 'Ouvert';
      case 'regularise':
        return 'Régularisé';
      default:
        return statut;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _label,
        style: TextStyle(color: _color, fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }
}
