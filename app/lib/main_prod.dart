import 'bootstrap.dart';
import 'core/environment.dart';
import 'firebase_options_prod.dart' as prod_options;

Future<void> main() async {
  await bootstrap(
    environment: Environment.prod,
    firebaseOptions: prod_options.DefaultFirebaseOptions.currentPlatform,
  );
}
