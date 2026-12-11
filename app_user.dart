import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import '../screens/auth_screen.dart';
import '../screens/home_shell.dart';
import '../screens/welcome_screen.dart';

class _AuthRefresh extends ChangeNotifier {
  late final StreamSubscription _sub;
  _AuthRefresh(Stream<User?> s) {
    _sub = s.listen((_) => notifyListeners());
  }
  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}

GoRouter buildRouter() {
  final auth = FirebaseAuth.instance;
  return GoRouter(
    initialLocation: '/',
    refreshListenable: _AuthRefresh(auth.authStateChanges()),
    redirect: (context, state) {
      final loggedIn = auth.currentUser != null;
      final loc = state.matchedLocation;
      if (!loggedIn && loc == '/home') return '/';
      if (loggedIn && (loc == '/' || loc == '/auth')) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (_, __) => const WelcomeScreen()),
      GoRoute(path: '/auth', builder: (_, __) => const AuthScreen()),
      GoRoute(path: '/home', builder: (_, __) => const HomeShell()),
    ],
  );
}
