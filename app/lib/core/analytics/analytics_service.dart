import 'package:firebase_analytics/firebase_analytics.dart';

/// Typed analytics event API — docs/09-state-management.md §8. Feature code
/// must call these methods, never `FirebaseAnalytics.instance.logEvent`
/// directly, so every event name/param stays centrally reviewable.
class AnalyticsService {
  AnalyticsService(this._analytics);

  final FirebaseAnalytics _analytics;

  Future<void> eventCreated({required String eventId, required String sport, required String city}) {
    return _analytics.logEvent(
      name: 'event_created',
      parameters: {'event_id': eventId, 'sport': sport, 'city': city},
    );
  }

  Future<void> registrationCompleted({
    required String eventId,
    required String role,
    double? amount,
    required String source,
  }) {
    return _analytics.logEvent(
      name: 'registration_completed',
      parameters: {
        'event_id': eventId,
        'role': role,
        if (amount != null) 'amount': amount,
        'source': source,
      },
    );
  }

  Future<void> paymentSucceeded({required String eventId, required double amount}) {
    return _analytics.logEvent(
      name: 'payment_succeeded',
      parameters: {'event_id': eventId, 'amount': amount},
    );
  }

  Future<void> paymentFailed({required String eventId, required String reason}) {
    return _analytics.logEvent(
      name: 'payment_failed',
      parameters: {'event_id': eventId, 'reason': reason},
    );
  }

  Future<void> scorecardShared({required String eventId, required String source}) {
    return _analytics.logEvent(
      name: 'scorecard_shared',
      parameters: {'event_id': eventId, 'source': source},
    );
  }

  Future<void> communityJoined({required String communityId}) {
    return _analytics.logEvent(
      name: 'community_joined',
      parameters: {'community_id': communityId},
    );
  }

  Future<void> boostPurchased({required String eventId, required String tier, required double amount}) {
    return _analytics.logEvent(
      name: 'boost_purchased',
      parameters: {'event_id': eventId, 'tier': tier, 'amount': amount},
    );
  }

  Future<void> setUserRole(String role) => _analytics.setUserProperty(name: 'role', value: role);
}
