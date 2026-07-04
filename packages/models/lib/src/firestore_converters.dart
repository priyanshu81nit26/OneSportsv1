import 'package:cloud_firestore/cloud_firestore.dart';

/// Shared Timestamp <-> DateTime helpers for hand-written `fromJson`/`toJson`
/// glue where a model's field crosses the Firestore Timestamp boundary.
class FirestoreDateConverter {
  const FirestoreDateConverter._();

  static DateTime fromTimestamp(Object? value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    throw ArgumentError('Expected Timestamp or DateTime, got: $value');
  }

  static Timestamp toTimestamp(DateTime value) => Timestamp.fromDate(value);
}
