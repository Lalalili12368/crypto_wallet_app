import '../models/user_model.dart';

class AuthService {
  final List<User> _users = [];

  User? register(String username, String email, String password) {
    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: username,
      email: email,
      password: password,
    );
    _users.add(newUser);
    return newUser;
  }

  User? login(String email, String password) {
    try {
      return _users.firstWhere(
        (user) => user.email == email && user.password == password,
      );
    } catch (e) {
      return null;
    }
  }
}
