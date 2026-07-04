import 'package:core/core.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:google_sign_in/google_sign_in.dart';

import '../domain/auth_repository.dart';
import '../domain/auth_user.dart';

/// Cloud-facing implementation of [AuthRepository]. Maps every
/// `FirebaseAuthException` onto a typed [Failure] at this boundary — nothing
/// above `data/` ever sees a raw platform exception (docs/09 §4).
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository(this._auth, this._googleSignIn);

  final fb.FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  AuthUser _map(fb.User user) => AuthUser(
        uid: user.uid,
        email: user.email,
        phoneNumber: user.phoneNumber,
        displayName: user.displayName,
        photoUrl: user.photoURL,
        emailVerified: user.emailVerified,
      );

  @override
  Stream<AuthUser?> authStateChanges() {
    return _auth.authStateChanges().map((user) => user == null ? null : _map(user));
  }

  @override
  Future<Result<AuthUser>> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return const Result.err(ValidationFailure('Sign-in was cancelled.'));
      }
      final googleAuth = await googleUser.authentication;
      final credential = fb.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final result = await _auth.signInWithCredential(credential);
      if (result.user == null) {
        return const Result.err(UnknownFailure('Google sign-in returned no user.'));
      }
      return Result.ok(_map(result.user!));
    } on fb.FirebaseAuthException catch (e) {
      return Result.err(_mapAuthException(e));
    } catch (e) {
      return Result.err(UnknownFailure('Google sign-in failed.', e));
    }
  }

  @override
  Future<Result<void>> sendPhoneOtp(
    String phoneNumber, {
    required void Function(String verificationId) onCodeSent,
  }) async {
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        // Auto-retrieval on Android completes sign-in without user input;
        // verifyOtp() below still covers manual entry + iOS.
        verificationCompleted: (_) {},
        verificationFailed: (e) => throw e,
        codeSent: (verificationId, _) => onCodeSent(verificationId),
        codeAutoRetrievalTimeout: (_) {},
      );
      return const Result.ok(null);
    } on fb.FirebaseAuthException catch (e) {
      return Result.err(_mapAuthException(e));
    } catch (e) {
      return Result.err(UnknownFailure('Could not send OTP.', e));
    }
  }

  @override
  Future<Result<AuthUser>> verifyOtp({
    required String verificationId,
    required String smsCode,
  }) async {
    try {
      final credential = fb.PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );
      final result = await _auth.signInWithCredential(credential);
      if (result.user == null) {
        return const Result.err(UnknownFailure('OTP verification returned no user.'));
      }
      return Result.ok(_map(result.user!));
    } on fb.FirebaseAuthException catch (e) {
      return Result.err(_mapAuthException(e));
    } catch (e) {
      return Result.err(UnknownFailure('OTP verification failed.', e));
    }
  }

  @override
  Future<Result<void>> signOut() async {
    try {
      await Future.wait([_auth.signOut(), _googleSignIn.signOut()]);
      return const Result.ok(null);
    } catch (e) {
      return Result.err(UnknownFailure('Sign-out failed.', e));
    }
  }

  Failure _mapAuthException(fb.FirebaseAuthException e) {
    return switch (e.code) {
      'invalid-verification-code' || 'invalid-phone-number' =>
        ValidationFailure(e.message ?? 'Invalid code.'),
      'too-many-requests' => const RateLimitedFailure(),
      'network-request-failed' => const NetworkFailure(),
      'user-disabled' => const PermissionFailure('This account has been disabled.'),
      _ => UnknownFailure(e.message ?? 'Authentication error.', e),
    };
  }
}
