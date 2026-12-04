// lib/core/router/app_router.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:rashd1/presentation/screens/main_scaffold.dart';
import 'package:rashd1/presentation/screens/splash/splash_screen.dart'; // سطر جديد

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash', // نبدأ من هنا ✨
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const MainScaffold(),
      ),
    ],
  );
});
   