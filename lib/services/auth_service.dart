import '../models/user_model.dart';

class AuthService {
  UserModel? _currentUser;

  UserModel login(String name) {
    _currentUser = UserModel(name: name);
    return _currentUser!;
  }

  UserModel? get currentUser => _currentUser;

  void logout() {
    _currentUser = null;
  }
}
