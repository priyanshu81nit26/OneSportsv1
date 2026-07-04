import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Three isolated Firebase projects, one per environment — never shared
/// state (docs/03-system-architecture.md §6, docs/14-deployment.md §1).
enum Environment { dev, staging, prod }

/// Overridden in [bootstrap] before `runApp`; never read before that.
final environmentProvider = Provider<Environment>(
  (ref) => throw UnimplementedError('environmentProvider must be overridden in bootstrap()'),
);

