import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../repositories/user_repository.dart';

class AuthController extends ChangeNotifier {
  final UserRepository userRepository;

  AuthController({required this.userRepository});

  String _phoneNumber = '';
  String _otpCode = '';
  bool _isLoading = false;
  String? _errorMessage;

  String get phoneNumber => _phoneNumber;
  String get otpCode => _otpCode;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  UserModel get currentUser => userRepository.currentUser;
  bool get isAuthenticated => userRepository.currentUser.isPhoneVerified;

  void setPhoneNumber(String phone) {
    _phoneNumber = phone;
    notifyListeners();
  }

  void setOtpCode(String code) {
    _otpCode = code;
    notifyListeners();
  }

  Future<bool> sendOtp() async {
    if (_phoneNumber.length < 9) {
      _errorMessage = 'Please enter a valid mobile phone number';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // Simulate network request
    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> verifyOtp(String code) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800));

    final success = userRepository.verifyOtp(code);
    _isLoading = false;

    if (!success) {
      _errorMessage = 'Invalid 6-digit OTP code. Please try again.';
    }

    notifyListeners();
    return success;
  }
}
