import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthState {
  final bool isLoading;
  final bool isVerifying;
  final String? phone;
  final bool? otpValid;

  const AuthState({
    this.isLoading = false,
    this.isVerifying = false,
    this.phone,
    this.otpValid,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isVerifying,
    String? phone,
    bool? otpValid,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isVerifying: isVerifying ?? this.isVerifying,
      phone: phone ?? this.phone,
      otpValid: otpValid,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  static const String hardcodedOtp = "123456";

  void sendOtp(String phone) {
    state = state.copyWith(isLoading: true, phone: phone, otpValid: null);
    Future.delayed(const Duration(seconds: 2), () {
      state = state.copyWith(isLoading: false);
    });
  }

  void resendOtp() {
    state = state.copyWith(isVerifying: true, otpValid: null);
    Future.delayed(const Duration(seconds: 2), () {
      state = state.copyWith(isVerifying: false);
    });
  }

  bool validateOtp(String enteredOtp) {
    final isValid = enteredOtp == hardcodedOtp;
    state = state.copyWith(otpValid: isValid);
    return isValid;
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(),
);
