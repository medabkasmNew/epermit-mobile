/// How often each kind of data is refreshed.
abstract final class AppPolling {
  static const serverStatus = Duration(seconds: 10);
  static const overview = Duration(seconds: 5);
  static const plantMap = Duration(seconds: 5);
  static const home = Duration(seconds: 5);
  static const pool = Duration(seconds: 1);
}