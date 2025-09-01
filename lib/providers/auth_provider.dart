import 'package:flutter/material.dart';

/// Simple Auth provider that simulates login via a mock API.
/// Shows loading state so UI can show inline loader on button press.
class AuthProvider with ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;

  /// Simulate sign-in
  Future<void> signIn() async {
    _loading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2)); // simulate network
    _loading = false;
    notifyListeners();
    // Real app: set token/user here
  }
}
