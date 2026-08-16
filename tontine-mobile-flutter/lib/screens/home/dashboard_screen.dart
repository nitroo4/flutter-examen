import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/tontine_provider.dart';
import '../../providers/auth_provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/empty_state.dart';
import 'package:go_router/go_router.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tontineProvider = context.watch<TontineProvider>();
    final auth = context.watch<AuthProvider>();
    final isMembre = auth.user?.role == 'membre';

    return Scaffold(
      appBar: AppBar(
        title: Text('Bonjour, ${auth.user?.nom ?? ''}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => auth.logout(),
          ),
        ],
      ),
      body: tontineProvider.isLoading
          ? const LoadingView()
          : tontineProvider.tontines.isEmpty
              ? const EmptyState(icon: Icons.savings_outlined, message: "Aucune tontine pour le moment.\nCréez-en une pour démarrer.")
              : RefreshIndicator(
                  onRefresh: tontineProvider.loadTontines,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: tontineProvider.tontines.length,
                    itemBuilder: (context, i) {
                      final t = tontineProvider.tontines[i];
                      final isSelected = tontineProvider.selected?.id == t.id;
                      return Card(
                        color: isSelected ? AppColors.primary.withOpacity(0.08) : null,
                        child: ListTile(
                          onTap: () => tontineProvider.select(t),
                          title: Text(t.nom, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('${Formatters.montant(t.montantCotisation, devise: t.devise)} / ${t.frequence}'),
                          trailing: isSelected ? const Icon(Icons.check_circle, color: AppColors.primary) : null,
                        ),
                      );
                    },
                  ),
                ),
    floatingActionButton: isMembre
        ? null
        : FloatingActionButton.extended(
            onPressed: () => context.push('/tontines/new'),
            icon: const Icon(Icons.add),
            label: const Text('Nouvelle tontine'),
      ),
    );
  }
}
