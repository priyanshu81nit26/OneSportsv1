/// Client-side validation mirrors — the Cloud Functions layer re-validates
/// everything server-side (docs/06-security-rules.md); these exist purely
/// for immediate UI feedback, not as a trust boundary.
class Validators {
  const Validators._();

  static final RegExp _email = RegExp(r'^[\w.+-]+@[\w-]+\.[a-zA-Z]{2,}$');

  /// India phone: 10 digits, optionally prefixed with +91 / 91 / 0.
  static final RegExp _indianPhone = RegExp(r'^(?:\+?91|0)?[6-9]\d{9}$');

  /// Username per docs/01-requirements.md §2 Module 1: 3-30 chars,
  /// lowercase alphanumeric + underscore.
  static final RegExp _username = RegExp(r'^[a-z0-9_]{3,30}$');

  static const _reservedUsernames = {'onesports', 'admin', 'support', 'root'};

  static bool isValidEmail(String value) => _email.hasMatch(value.trim());

  static bool isValidIndianPhone(String value) =>
      _indianPhone.hasMatch(value.trim());

  static bool isValidUsername(String value) {
    final v = value.trim().toLowerCase();
    return _username.hasMatch(v) && !_reservedUsernames.contains(v);
  }

  static bool isNotBlank(String value) => value.trim().isNotEmpty;
}
