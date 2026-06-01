import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isAuthenticated = false;

  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _isAuthenticated;

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    _currentUser = const UserModel(
      id: 'user1',
      name: 'John Doe',
      email: 'john.doe@example.com',
      bio: 'Flutter enthusiast and mobile developer',
      contentCount: 12,
      followerCount: 245,
    );
    _isAuthenticated = true;
    notifyListeners();
    return true;
  }

  Future<bool> signup(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    _currentUser = UserModel(
      id: 'user_new',
      name: name,
      email: email,
      contentCount: 0,
      followerCount: 0,
    );
    _isAuthenticated = true;
    notifyListeners();
    return true;
  }

  void logout() {
    _currentUser = null;
    _isAuthenticated = false;
    notifyListeners();
  }

  void updateProfile(String name, String bio) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(name: name, bio: bio);
      notifyListeners();
    }
  }
}
