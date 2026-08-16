import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/tontine_provider.dart';
import '../../providers/membre_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/error_view.dart';
import '../../widgets/status_badge.dart';
import 'add_membre_sheet.dart';

class MembresScreen extends StatefulWidget {
  const MembresScreen({super.key});

  @override
  State<MembresScreen> createState() => _MembresScreenState();
}

class _MembresScreenState extends State<MembresScreen> {
  String? _lastTontineId;

  @override
  Widget build(BuildContext context) {
    final tontine = context.watch<TontineProvider>().selected;
    final membreProvider = context.watch<MembreProvider>();
    final auth = context.watch<AuthProvider>();
    final isMembre = auth.user?.role == 'membre';

    if (tontine != null && tontine.id != _lastTontineId) {
      _lastTontineId = tontine.id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<MembreProvider>().load(tontine.id);
      });
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Membres')),
      body: tontine == null
          ? const EmptyState(icon: Icons.people_outline, message: 'Sélectionnez une tontine sur l\'accueil')
          : membreProvider.isLoading
              ? const LoadingView()
              : membreProvider.errorMessage != null
                  ? ErrorView(message: membreProvider.errorMessage!, onRetry: () => membreProvider.load(tontine.id))
                  : membreProvider.membres.isEmpty
                      ? const EmptyState(icon: Icons.person_add_alt, message: 'Aucun membre. Ajoutez le premier membre.')
                      : RefreshIndicator(
                          onRefresh: () => membreProvider.load(tontine.id),
                          child: ListView.separated(
                            padding: const EdgeInsets.all(16),
                            itemCount: membreProvider.membres.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 8),
                            itemBuilder: (context, i) {
                              final m = membreProvider.membres[i];
                              return Card(
                                child: ListTile(
                                  leading: CircleAvatar(child: Text(m.nom.isNotEmpty ? m.nom[0].toUpperCase() : '?')),
                                  title: Text(m.nomComplet),
                                  subtitle: Text(m.telephone),
                                  trailing: StatusBadge(statut: m.statut),
                                ),
                              );
                            },
                          ),
                        ),
      floatingActionButton: (tontine == null || isMembre)
    ? null
    : FloatingActionButton(
        onPressed: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) => AddMembreSheet(tontineId: tontine.id),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
