import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_user.freezed.dart';

/// The authenticated identity — deliberately smaller than [UserProfile]
/// (models package): this is what Firebase Auth gives us before the
/// Firestore profile document has necessarily been created (docs/07 §identity
/// `onUserCreate` trigger seeds the profile after this exists).
@freezed
class AuthUser with _$AuthUser {
  const factory AuthUser({
    required String uid,
    String? email,
    String? phoneNumber,
    String? displayName,
    String? photoUrl,
    required bool emailVerified,
  }) = _AuthUser;
}
