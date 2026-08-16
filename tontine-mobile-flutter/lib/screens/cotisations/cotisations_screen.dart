import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/tontine_provider.dart';
import '../../providers/cotisation_provider.dart';
import '../../core/utils/formatters.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/status_badge.dart';
import '../contributions/enregistrer_contribution_sheet.dart';

class CotisationsScreen extends StatefulWidget {
  const CotisationsScreen({super.key});

  @override
  State<CotisationsScreen> createState() => _CotisationsScreenState();
}

class _CotisationsScreenState extends State<CotisationsScreen> {
  String? _lastTontineId;

  @override
  Widget build(BuildContext context) {
    final tontine = context.watch<TontineProvider>().selected;
    final cotisationProvider = context.watch<CotisationProvider>();

    if (tontine != null && tontine.id != _lastTontineId) {
      _lastTontineId = tontine.id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<CotisationProvider>().loadByTontine(tontine.id);
      });
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Cotisations')),
      body: tontine == null
          ? const EmptyState(icon: Icons.payments_outlined, message: 'Sélectionnez une tontine sur l\'accueil')
          : cotisationProvider.isLoading
              ? const LoadingView()
              : cotisationProvider.cotisations.isEmpty
                  ? const EmptyState(icon: Icons.receipt_long, message: 'Aucune cotisation. Générez le calendrier d\'abord.')
                  : RefreshIndicator(
                      onRefresh: () => cotisationProvider.loadByTontine(tontine.id),
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: cotisationProvider.cotisations.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, i) {
                          final c = cotisationProvider.cotisations[i];
                          return Card(
                            child: ListTile(
                              title: Text(c.membreNom ?? 'Membre'),
                              subtitle: Text(
                                '${Formatters.montant(c.montantDu, devise: tontine.devise)} · échéance ${Formatters.date(c.dateEcheance)}',
                              ),
                              trailing: StatusBadge(statut: c.statut),
                              onTap: c.statut == 'payee'
                                  ? null
                                  : () => showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        builder: (_) => EnregistrerContributionSheet(cotisation: c),
                                      ),
                            ),
                          );
                        },
                      ),
                    ),
    );
  }
}
