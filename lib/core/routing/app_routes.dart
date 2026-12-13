/// Every screen address of the app. The only file with path strings.
class AppRoutes {
  AppRoutes._();

  // Outside the shell
  static const splash = '/splash';
  static const login = '/login';
  static const debug = '/debug'; // registered in debug builds only

  // The four tabs
  static const home = '/home';
  static const permits = '/permits';
  static const review = '/review';
  static const profile = '/profile';

  // Profile sub-pages. The segment is what the router registers under
  // /profile; the full location is what you navigate to.
  static const contactSegment = 'contact';
  static const aboutSegment = 'about';
  static const changePasswordSegment = 'change-password';

  static const contact = '$profile/$contactSegment';
  static const about = '$profile/$aboutSegment';
  static const changePassword = '$profile/$changePasswordSegment';
}