import 'package:aibuzz_assignment/core/services/get_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial()) {
    checkAuthStatus();
  }

  // ### CHANGE THIS #### - Check authentication status
  void checkAuthStatus() {
    debugPrint('=== AUTH CUBIT LOGS ===');
    debugPrint('Checking authentication status...');

    final hasCredentials = GetStorageService.hasCredentials();
    debugPrint('Has credentials: $hasCredentials');

    if (hasCredentials) {
      debugPrint('✅ User is authenticated, showing home screen');
      emit(AuthAuthenticated());
    } else {
      debugPrint('❌ User is not authenticated, showing login screen');
      emit(AuthUnauthenticated());
    }
  }

  // ### CHANGE THIS #### - Login user
  void login(String email, String password) async {
    try {
      debugPrint('=== AUTH CUBIT LOGS ===');
      debugPrint('Login attempt for email: $email');

      emit(AuthLoading());

      // Simulate login process
      await Future.delayed(const Duration(seconds: 1));

      // Store credentials
      await GetStorageService.storeCredentials(email, password);

      debugPrint('✅ Login successful, storing credentials');
      emit(AuthAuthenticated());
    } catch (e) {
      debugPrint('❌ Login failed: $e');
      emit(AuthError(message: 'Login failed: $e'));
    }
  }

  // ### CHANGE THIS #### - Logout user
  void logout() async {
    try {
      debugPrint('=== AUTH CUBIT LOGS ===');
      debugPrint('Logging out user...');

      // Clear stored credentials
      await GetStorageService.clearCredentials();

      debugPrint('✅ Logout successful');
      emit(AuthUnauthenticated());
    } catch (e) {
      debugPrint('❌ Logout failed: $e');
      emit(AuthError(message: 'Logout failed: $e'));
    }
  }
}
