/// Typed collection-path constants mirroring docs/05-firestore-schema.md §1.
/// Features must reference these instead of hand-typing collection strings,
/// so a schema change is a one-file edit.
class FirestorePaths {
  const FirestorePaths._();

  static const String users = 'users';
  static const String usernames = 'usernames';
  static const String friendRequests = 'friendRequests';
  static const String events = 'events';
  static const String communities = 'communities';
  static const String payments = 'payments';
  static const String payouts = 'payouts';
  static const String boosts = 'boosts';
  static const String coaching = 'coaching';
  static const String vendors = 'vendors';
  static const String notifications = 'notifications';
  static const String matchmaking = 'matchmaking';
  static const String organizations = 'organizations';
  static const String championships = 'championships';
  static const String analytics = 'analytics';
  static const String leaderboards = 'leaderboards';
  static const String calendar = 'calendar';
  static const String reports = 'reports';
  static const String auditLog = 'auditLog';
  static const String activity = 'activity';

  // --- Event subcollections ---
  static const String registrations = 'registrations';
  static const String scores = 'scores';
  static const String scoreEvents = 'events'; // events/{id}/scores/{m}/events/{seq}
  static const String shards = 'shards';
  static const String brackets = 'brackets';
  static const String media = 'media';
  static const String votes = 'votes';
  static const String judgeScores = 'judgeScores';
  static const String checkins = 'checkins';
  static const String volunteers = 'volunteers';
  static const String waitlist = 'waitlist';

  // --- Community subcollections ---
  static const String members = 'members';
  static const String posts = 'posts';
  static const String discussions = 'discussions';
  static const String messages = 'messages';
  static const String challenges = 'challenges';
}
