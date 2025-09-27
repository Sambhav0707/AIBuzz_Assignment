import 'package:aibuzz_assignment/core/common/cubit/auth_cubit.dart';
import 'package:aibuzz_assignment/features/auth/presentation/screens/login_screen.dart';
import 'package:aibuzz_assignment/features/home/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        debugPrint('=== MAIN SCREEN LOGS ===');
        debugPrint('Building with auth state: ${state.runtimeType}');

        if (state is AuthLoading) {
          debugPrint('🔄 Showing loading screen');
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (state is AuthAuthenticated) {
          debugPrint('✅ User is authenticated, showing home screen');
          return const HomeScreen();
        } else if (state is AuthUnauthenticated) {
          debugPrint('❌ User is not authenticated, showing login screen');
          return const LoginScreen();
        } else if (state is AuthError) {
          debugPrint('❌ Auth error: ${state.message}');
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    'Authentication Error',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    state.message,
                    style: const TextStyle(fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<AuthCubit>().checkAuthStatus();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        debugPrint('🏠 Default: showing loading screen');
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      },
    );
  }
}
