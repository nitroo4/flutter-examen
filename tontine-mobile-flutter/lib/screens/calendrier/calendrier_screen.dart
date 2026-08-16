import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/tontine_provider.dart';
import '../../providers/calendrier_provider.dart';
import '../../core/utils/formatters.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/status_badge.dart';

class CalendrierScreen extends StatefulWidget {
  const CalendrierScreen({super.key});

  @override
  State<CalendrierScreen> createState() => _CalendrierScreenState();
}

class _CalendrierScreenState extends State<CalendrierScreen> {
  String? _lastTontineId;

  @override
  Widget build(BuildContext context) {
    final tontine = context.watch<TontineProvider>().selected;
    final calProvider = context.watch<CalendrierProvider>();

    if (tontine != null && tontine.id != _lastTontineId) {
      _lastTontineId = tontine.id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<CalendrierProvider>().load(tontine.id);
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendrier'),
        actions: [
          if (tontine != null)
            IconButton(
              icon: const Icon(Icons.autorenew),
              tooltip: 'Générer le calendrier',
              onPressed: () => context.read<CalendrierProvider>().genererCalendrier(tontine.id),
            ),
        ],
      ),
      body: tontine == null
          ? const EmptyState(icon: Icons.calendar_month_outlined, message: 'Sélectionnez une tontine sur l\'accueil')
          : calProvider.isLoading
              ? const LoadingView()
              : calProvider.seances.isEmpty
                  ? const EmptyState(
                      icon: Icons.event_busy,
                      message: 'Aucune séance planifiée.\nUtilisez le bouton en haut pour générer le calendrier.',
                    )
                  : RefreshIndicator(
                      onRefresh: () => calProvider.load(tontine.id),
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: calProvider.seances.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, i) {
                          final s = calProvider.seances[i];
                          return Card(
                            child: ListTile(
                              leading: CircleAvatar(child: Text('${s.numeroSeance}')),
                              title: Text(Formatters.date(s.dateSeance)),
                              subtitle: const Text('Bénéficiaire du tour'),
                              trailing: StatusBadge(statut: s.statut),
                            ),
                          );
                        },
                      ),
                    ),
    );
  }
}
