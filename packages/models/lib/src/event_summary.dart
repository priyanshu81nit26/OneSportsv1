import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_summary.freezed.dart';
part 'event_summary.g.dart';

enum EventStatus { draft, published, live, completed, cancelled }

/// Denormalized event-card projection used by discovery/list screens —
/// the full `/events/{eventId}` document (docs/05) has more fields; feature
/// `domain` layers extend this rather than duplicating it.
@freezed
class EventSummary with _$EventSummary {
  const factory EventSummary({
    required String eventId,
    required String title,
    required String category,
    required String creatorId,
    required String geohash,
    required DateTime startDate,
    @Default(EventStatus.draft) EventStatus status,
    @Default(0) int registrationCount,
    @Default(false) bool liveNow,
    @Default(false) bool cashEnabled,
    String? bannerUrl,
  }) = _EventSummary;

  factory EventSummary.fromJson(Map<String, dynamic> json) =>
      _$EventSummaryFromJson(json);
}
