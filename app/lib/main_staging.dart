import 'bootstrap.dart';
import 'core/environment.dart';
import 'firebase_options_staging.dart' as staging_options;

Future<void> main() async {
  await bootstrap(
    environment: Environment.staging,
    firebaseOptions: staging_options.DefaultFirebaseOptions.currentPlatform,
  );
}
