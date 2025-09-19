// userProvider.dart
import 'package:flutter/material.dart';
import 'user_models.dart';

class UserProvider extends ChangeNotifier {
  UserModel _user = UserModel.empty();
  bool _isLoggedIn = false;
  
  UserModel get user => _user;
  bool get isLoggedIn => _isLoggedIn;

  // Sign up new user
  void signUp(UserModel data) {
    _user = data;
    notifyListeners();
  }

  // Sign in existing user
  bool signIn(UserModel data) {
    if (data.email == _user.email && data.password == _user.password) {
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  // Sign out user
  void signOut() {
    _isLoggedIn = false;
    notifyListeners();
  }

  // Update user details
  void updateUserDetail(Map<String, dynamic> data) {
    if (data['type'] == 'name') {
      _user.userName = data['data'].toString();
    } else if (data['type'] == 'email') {
      _user.email = data['data'].toString();
    } else if (data['type'] == 'image') {
      _user.imagePath = data['data'].toString();
    }
    notifyListeners();
  }

  // Get user display name
  String get displayName {
    if (_user.userName?.isNotEmpty == true) {
      return _user.userName!;
    }
    return _user.email?.split('@').first ?? 'User';
  }
}