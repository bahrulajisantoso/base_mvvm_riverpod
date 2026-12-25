/// Centralized route path definitions.
abstract final class Routes {
  static const home = '/';
  static const login = '/login';
  static const itemDetailRelative = 'items/:id';

  static String itemDetailWithId(String id) => '/items/$id';
}
