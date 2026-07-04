import 'bootstrap.dart';
import 'core/environment.dart';
import 'firebase_options_dev.dart' as dev_options;

Future<void> main() async {
  await bootstrap(
    environment: Environment.dev,
    firebaseOptions: dev_options.DefaultFirebaseOptions.currentPlatform,
  );
}
