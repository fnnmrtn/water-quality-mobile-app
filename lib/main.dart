import 'package:water_quality_mobile/app/view/app.dart';
import 'package:water_quality_mobile/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
