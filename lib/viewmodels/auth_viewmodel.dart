
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:first_flutter/models/user.dart';
import 'package:first_flutter/services/firebase_auth_service.dart';
import 'package:first_flutter/service_locator.dart';

final authViewModelProvider = NotifierProvider<AuthViewModel, User?>(AuthViewModel.new);

class AuthViewModel extends Notifier<User?> {
  final FirebaseAuthService _authService = getIt<FirebaseAuthService>();

  @override
  User? build() {
    return null; // Initial state
  }

  Future<void> signIn(String email, String password) async {
    final user = await _authService.signInWithEmailAndPassword(email, password);
    if (user != null) {
      state = User(uid: user.uid, email: user.email!);
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
    state = null;
  }
}
