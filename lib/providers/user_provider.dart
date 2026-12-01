import 'package:flutter/foundation.dart';

import '../models/user_model.dart';
import '../services/user_service.dart';

enum UserState { loading, loaded, error }

class UserProvider extends ChangeNotifier {
  final UserService _service;

  UserProvider({UserService? service}) : _service = service ?? UserService();

  UserState _state = UserState.loading;
  List<UserModel> _users = [];
  String _errorMessage = '';

  UserState get state => _state;
  List<UserModel> get users => _users;
  String get errorMessage => _errorMessage;

  Future<void> fetchUsers() async {
    _state = UserState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _users = await _service.fetchUsers();
      _state = UserState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _state = UserState.error;
    }
    notifyListeners();
  }
}
