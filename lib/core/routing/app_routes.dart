import 'dart:io';

class AppRoutes {
  static const String splash = '/splash';

  static const String mainTab = '/main-tab';
  static const String dashboard = '/dashboard';
  static const String watch = '/watch';
  static const String mediaLibrary = '/media-library';
  static const String more = '/more';

  // Show splash screen only on Android, go directly to home on other platforms
  static String get initialRoute =>
      mainTab; //Platform.isAndroid ? splash : mainTab;
}
