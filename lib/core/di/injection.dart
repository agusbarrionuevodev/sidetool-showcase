import 'package:get_it/get_it.dart';
import 'injection.config.dart';

final GetIt sl = GetIt.instance;

Future<void> initInjection() async {
  sl.init();
}

