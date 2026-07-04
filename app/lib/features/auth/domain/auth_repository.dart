import 'package:core/core.dart';

import 'auth_user.dart';

/// Repository interface — no Flutter/Firebase imports (docs/09 §2). The
/// `data/` layer implements this against `firebase_auth` + `google_sign_in`.
abstract class AuthRepository {
  Stream<AuthUser?> authStateChanges();

  Future<Result<AuthUser>> signInWithGoogle();

  /// Starts India phone-OTP verification. [onCodeSent] receives the
  /// verification id to pass into [verifyOtp].
  Future<Result<void>> sendPhoneOtp(
    String phoneNumber, {
    required void Function(String verificationId) onCodeSent,
  });

  Future<Result<AuthUser>> verifyOtp({
    required String verificationId,
    required String smsCode,
  });

  Future<Result<void>> signOut();
}
