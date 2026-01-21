import 'package:logger/logger.dart';

void debug(Object? object) {
  Logger().d(object);
}

void debugInfo(Object? object) {
  Logger().i(object);
}

void debugError(Object? object, {StackTrace? strackTrace}) {
  Logger().e(object);
}
