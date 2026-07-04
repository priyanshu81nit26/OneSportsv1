import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

enum VerificationTier { unverified, emailVerified, phoneVerified, idVerified }

enum ProfileVisibility { public, friendsOnly, private }

/// Mirrors `/users/{userId}` (docs/05-firestore-schema.md §1). Denormalized
/// counters (friendCount, followerCount) are Cloud-Functions-maintained —
/// the client never writes them directly (docs/06 §2).
@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String userId,
    required String username,
    required String displayName,
    String? avatarUrl,
    String? bio,
    String? city,
    @Default([]) List<String> interests,
    String? skillLevel,
    @Default(VerificationTier.unverified) VerificationTier verificationTier,
    @Default(ProfileVisibility.public) ProfileVisibility privacy,
    @Default(0) int friendCount,
    @Default(0) int followerCount,
    @Default('none') String payoutKycStatus,
    @Default(1) int schemaVersion,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}
