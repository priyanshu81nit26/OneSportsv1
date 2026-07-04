import 'package:core/core.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/firebase_auth_repository.dart';
import '../domain/auth_repository.dart';
import '../domain/auth_user.dart';

part 'auth_controller.g.dart';

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return FirebaseAuthRepository(fb.FirebaseAuth.instance, GoogleSignIn());
}

/// Drives the login screen + the router's auth redirect. `state` is
/// `AsyncValue<AuthUser?>` — loading while Firebase resolves the current
/// session, then the live auth-state stream (docs/09 §3 AsyncNotifier pattern).
@riverpod
class AuthController extends _$AuthController {
  @override
  Stream<AuthUser?> build() {
    return ref.watch(authRepositoryProvider).authStateChanges();
  }

  Future<Result<AuthUser>> signInWithGoogle() {
    return ref.read(authRepositoryProvider).signInWithGoogle();
  }

  Future<Result<void>> sendPhoneOtp(
    String phoneNumber, {
    required void Function(String verificationId) onCodeSent,
  }) {
    return ref.read(authRepositoryProvider).sendPhoneOtp(phoneNumber, onCodeSent: onCodeSent);
  }

  Future<Result<AuthUser>> verifyOtp({required String verificationId, required String smsCode}) {
    return ref
        .read(authRepositoryProvider)
        .verifyOtp(verificationId: verificationId, smsCode: smsCode);
  }

  Future<Result<void>> signOut() {
    return ref.read(authRepositoryProvider).signOut();
  }
}
