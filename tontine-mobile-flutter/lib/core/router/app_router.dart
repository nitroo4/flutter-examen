import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/home/home_shell.dart';
import '../../screens/tontines/new_tontine_screen.dart';

GoRouter buildRouter(AuthProvider auth) {
  return GoRouter(
    initialLocation: '/login',
    refreshListenable: auth,
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/register', builder: (context, state) => const RegisterScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeShell()),
      GoRoute(path: '/tontines/new', builder: (context, state) => const NewTontineScreen()),
    ],
    redirect: (context, state) {
      final isAuth = auth.status == AuthStatus.authenticated;
      final goingToAuthPages = state.matchedLocation == '/login' || state.matchedLocation == '/register';

      if (auth.status == AuthStatus.unknown) return null; // en attente du checkAuth initial
      if (!isAuth && !goingToAuthPages) return '/login';
      if (isAuth && goingToAuthPages) return '/home';
      return null;
    },
  );
}
