import 'imports/core_imports.dart';
import 'imports/packages_imports.dart';
import 'app.dart';

Future<void> main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await EasyLocalization.ensureInitialized();
  await dotenv.load(fileName: '.env');

  await AppConfig.init();
  await HiveService.instance.init();

  runApp(const LocalizationWrapper(child: StateWrapper(child: App())));
}
