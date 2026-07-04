/// Cross-feature immutable entities. Concrete per-feature models live inside
/// each feature's `domain/` layer — only entities genuinely shared across
/// features (user, event summary) belong here (docs/08 §2 "Rule").
library models;

export 'src/user_profile.dart';
export 'src/event_summary.dart';
export 'src/firestore_converters.dart';
