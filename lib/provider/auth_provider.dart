import 'package:flutter/foundation.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void setError(String? error) {
    _errorMessage = error;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    setLoading(true);
    clearError();

    try {
      await Future.delayed(const Duration(seconds: 2));

      if (email.isEmpty || password.isEmpty) {
        setError('Email and password are required');
        return false;
      }

      if (!email.contains('@')) {
        setError('Please enter a valid email');
        return false;
      }

      if (password.length < 6) {
        setError('Password must be at least 6 characters');
        return false;
      }

      return true;
    } catch (e) {
      setError('Login failed: ${e.toString()}');
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> register(
    String name,
    String email,
    String password,
    String confirmPassword,
  ) async {
    setLoading(true);
    clearError();

    try {
      await Future.delayed(const Duration(seconds: 2));

      if (name.isEmpty) {
        setError('Name is required');
        return false;
      }

      if (email.isEmpty) {
        setError('Email is required');
        return false;
      }

      if (!email.contains('@')) {
        setError('Please enter a valid email');
        return false;
      }

      if (password.isEmpty) {
        setError('Password is required');
        return false;
      }

      if (password.length < 6) {
        setError('Password must be at least 6 characters');
        return false;
      }

      if (confirmPassword.isEmpty) {
        setError('Please confirm your password');
        return false;
      }

      if (password != confirmPassword) {
        setError('Passwords do not match');
        return false;
      }

      return true;
    } catch (e) {
      setError('Registration failed: ${e.toString()}');
      return false;
    } finally {
      setLoading(false);
    }
  }
}
