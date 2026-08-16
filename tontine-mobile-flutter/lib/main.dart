import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'providers/auth_provider.dart';
import 'providers/tontine_provider.dart';
import 'providers/membre_provider.dart';
import 'providers/calendrier_provider.dart';
import 'providers/cotisation_provider.dart';
import 'providers/contribution_provider.dart';
import 'providers/retard_provider.dart';
import 'providers/historique_provider.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const TontineApp());
}

class TontineApp extends StatelessWidget {
  const TontineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()..checkAuth()),
        ChangeNotifierProvider(create: (_) => TontineProvider()),
        ChangeNotifierProvider(create: (_) => MembreProvider()),
        ChangeNotifierProvider(create: (_) => CalendrierProvider()),
        ChangeNotifierProvider(create: (_) => CotisationProvider()),
        ChangeNotifierProvider(create: (_) => ContributionProvider()),
        ChangeNotifierProvider(create: (_) => RetardProvider()),
        ChangeNotifierProvider(create: (_) => HistoriqueProvider()),
      ],
      child: Builder(
        builder: (context) {
          final auth = context.watch<AuthProvider>();
          final router = buildRouter(auth);
          return MaterialApp.router(
            title: 'Tontine',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            routerConfig: router,
          );
        },
      ),
    );
  }
}
