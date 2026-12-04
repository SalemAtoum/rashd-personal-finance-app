import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rashd1/presentation/screens/main_scaffold.dart';
import '../../providers/app_providers.dart';
import 'login_screen.dart';

class AuthWrapper extends ConsumerWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. مراقبة حالة المستخدم ✨
    final authState = ref.watch(authProvider);

    // 2. القرار الذكي: إذا فيه مستخدم وديه للداشبورد، وإذا لا وديه للدخول ✨
    if (authState.user != null) {
      return const MainScaffold();
    } else {
      return const LoginScreen();
    }
  }
}