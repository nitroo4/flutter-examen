import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/tontine_provider.dart';
import '../../providers/retard_provider.dart';
import '../../core/utils/formatters.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/status_badge.dart';

class RetardsScreen extends StatefulWidget {
  const RetardsScreen({super.key});

  @override
  State<RetardsScreen> createState() => _RetardsScreenState();
}

class _RetardsScreenState extends State<RetardsScreen> {
  String? _lastTontineId;

  @override
  Widget build(BuildContext context) {
    final tontine = context.watch<TontineProvider>().selected;
    final retardProvider = context.watch<RetardProvider>();

    if (tontine != null && tontine.id != _lastTontineId) {
      _lastTontineId = tontine.id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<RetardProvider>().loadByTontine(tontine.id);
      });
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Retards')),
      body: tontine == null
          ? const EmptyState(icon: Icons.warning_amber_outlined, message: 'Sélectionnez une tontine sur l\'accueil')
          : retardProvider.isLoading
              ? const LoadingView()
              : retardProvider.retards.isEmpty
                  ? const EmptyState(icon: Icons.check_circle_outline, message: 'Aucun retard actuellement. 🎉')
                  : RefreshIndicator(
                      onRefresh: () => retardProvider.loadByTontine(tontine.id),
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: retardProvider.retards.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, i) {
                          final r = retardProvider.retards[i];
                          return Card(
                            child: ListTile(
                              leading: const CircleAvatar(
                                backgroundColor: AppColors.danger,
                                child: Icon(Icons.priority_high, color: Colors.white),
                              ),
                              title: Text(r.membreNom ?? 'Membre'),
                              subtitle: Text(
                                '${Formatters.montant(r.montantRestant, devise: tontine.devise)} restant · ${r.joursRetard} j de retard',
                              ),
                              trailing: StatusBadge(statut: r.statut),
                            ),
                          );
                        },
                      ),
                    ),
    );
  }
}
