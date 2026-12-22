import 'package:l2m2/models/user.dart';

class Auth {
  static final List<User> users = [];
  static User? current;

  static bool register(User user) {
    for (final user in users) {
      if (user.email == user.email) {
        return false;
      }
    }

    users.add(user);
    current = user;
    return true;
  }

  static bool login(String email, String password) {
    for (final user in users) {
      if (user.email == email && user.password == password) {
        current = user;
        return true;
      }
    }
    return false;
  }

  static void logout() {
    current = null;
  }
}