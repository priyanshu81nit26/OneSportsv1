/// Typed failures returned by repositories instead of thrown exceptions
/// (docs/09-state-management.md §4). Data-layer code maps Firebase/HTTP
/// exceptions onto these at the boundary — nothing above that boundary
/// should ever see a raw platform exception.
sealed class Failure {
  const Failure(this.message);

  final String message;
}

final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No network connection.']);
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

final class PermissionFailure extends Failure {
  const PermissionFailure([super.message = 'You do not have permission to do that.']);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Not found.']);
}

final class RateLimitedFailure extends Failure {
  const RateLimitedFailure([super.message = 'Too many requests — please slow down.']);
}

final class ConflictFailure extends Failure {
  const ConflictFailure(super.message);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Something went wrong.', this.cause]);

  final Object? cause;
}
