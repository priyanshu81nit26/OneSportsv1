import 'package:cloud_functions/cloud_functions.dart' hide Result;
import 'package:core/core.dart';

/// Thin wrapper over `FirebaseFunctions.httpsCallable` — the only way
/// features may reach a Cloud Functions callable (docs/07-api-contracts.md).
/// Every callable in `functions/` returns the standard `{code, message}`
/// error envelope on failure; this maps it onto [Failure] so features never
/// touch a raw [FirebaseFunctionsException].
class FunctionsClient {
  FunctionsClient(this._functions);

  final FirebaseFunctions _functions;

  /// Calls [name] with [data], returning a typed [Result]. [idempotencyKey]
  /// is threaded through for mutating calls per docs/07 §1 conventions.
  Future<Result<T>> call<T>(
    String name, {
    Map<String, dynamic>? data,
    String? idempotencyKey,
    required T Function(dynamic rawResult) parse,
  }) async {
    try {
      final callable = _functions.httpsCallable(name);
      final payload = <String, dynamic>{
        ...?data,
        if (idempotencyKey != null) 'idempotencyKey': idempotencyKey,
      };
      final response = await callable.call(payload);
      return Result.ok(parse(response.data));
    } on FirebaseFunctionsException catch (e) {
      return Result.err(_mapException(e));
    } catch (e) {
      return Result.err(UnknownFailure('Unexpected error calling $name', e));
    }
  }

  Failure _mapException(FirebaseFunctionsException e) {
    return switch (e.code) {
      'unauthenticated' || 'permission-denied' =>
        PermissionFailure(e.message ?? 'Permission denied.'),
      'invalid-argument' || 'failed-precondition' =>
        ValidationFailure(e.message ?? 'Invalid request.'),
      'resource-exhausted' => const RateLimitedFailure(),
      'already-exists' => ConflictFailure(e.message ?? 'Already exists.'),
      'not-found' => NotFoundFailure(e.message ?? 'Not found.'),
      'unavailable' || 'deadline-exceeded' => const NetworkFailure(),
      _ => UnknownFailure(e.message ?? 'Something went wrong.', e),
    };
  }
}
