import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/tontine_provider.dart';
import '../../providers/historique_provider.dart';
import '../../core/utils/formatters.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/empty_state.dart';

class HistoriqueScreen extends StatefulWidget {
  const HistoriqueScreen({super.key});

  @override
  State<HistoriqueScreen> createState() => _HistoriqueScreenState();
}

class _HistoriqueScreenState extends State<HistoriqueScreen> {
  String? _lastTontineId;

  static const _icons = {
    'membre_ajoute': Icons.person_add_alt,
    'membre_modifie': Icons.edit,
    'contribution_enregistree': Icons.payments,
    'retard_detecte': Icons.warning_amber,
    'retard_regularise': Icons.check_circle,
    'seance_creee': Icons.event_available,
    'seance_cloturee': Icons.event_busy,
  };

  @override
  Widget build(BuildContext context) {
    final tontine = context.watch<TontineProvider>().selected;
    final historiqueProvider = context.watch<HistoriqueProvider>();

    if (tontine != null && tontine.id != _lastTontineId) {
      _lastTontineId = tontine.id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<HistoriqueProvider>().load(tontine.id);
      });
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Historique')),
      body: tontine == null
          ? const EmptyState(icon: Icons.history, message: 'Sélectionnez une tontine sur l\'accueil')
          : historiqueProvider.isLoading
              ? const LoadingView()
              : historiqueProvider.items.isEmpty
                  ? const EmptyState(icon: Icons.history_toggle_off, message: 'Aucun évènement pour le moment')
                  : RefreshIndicator(
                      onRefresh: () => historiqueProvider.load(tontine.id),
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: historiqueProvider.items.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 4),
                        itemBuilder: (context, i) {
                          final h = historiqueProvider.items[i];
                          return ListTile(
                            leading: Icon(_icons[h.type] ?? Icons.circle_notifications_outlined),
                            title: Text(h.description),
                            subtitle: Text(Formatters.date(h.createdAt)),
                          );
                        },
                      ),
                    ),
    );
  }
}
