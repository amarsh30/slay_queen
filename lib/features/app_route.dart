import 'package:go_router/go_router.dart';
import 'package:slay_queen/core/storage/auth_storage.dart';
import 'package:slay_queen/features/home/presentation/pages/home_page.dart';
import 'package:slay_queen/features/register/presentation/pages/registrasi_page.dart';
import 'package:slay_queen/injection_container.dart' as di;

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  redirect: (context, state) {
    final authStorage = di.sl<AuthStorage>();
    final isLoggedIn = authStorage.isLoggedIn();
    final isGoingToRegister = state.matchedLocation == '/register';
    final isGoingToLogin = state.matchedLocation == '/login';

    // Jika sudah login dan mau ke register/login, redirect ke home
    if (isLoggedIn && (isGoingToRegister || isGoingToLogin)) {
      return '/home';
    }

    // Jika belum login dan mau ke home, redirect ke register
    if (!isLoggedIn && state.matchedLocation == '/home') {
      return '/register';
    }

    // Jika route adalah '/', redirect berdasarkan status login
    if (state.matchedLocation == '/') {
      return isLoggedIn ? '/home' : '/register';
    }

    return null; // Tidak ada redirect
  },
  routes: [
    GoRoute(path: '/', redirect: (context, state) => '/register'),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(path: '/home', builder: (context, state) => const HomePage()),
    GoRoute(path: '/login', builder: (context, state) => const RegisterPage()),
  ],
);
