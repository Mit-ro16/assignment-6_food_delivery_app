import 'package:equatable/equatable.dart';

class AuthState extends Equatable {
  final bool isLoading;
  final bool isOtpSent;
  final bool isVerified;
  final String? phoneNumber;
  final String? errorMessage;

  const AuthState({
    this.isLoading = false,
    this.isOtpSent = false,
    this.isVerified = false,
    this.phoneNumber,
    this.errorMessage,
  });

  factory AuthState.initial() {
    return const AuthState();
  }

  AuthState copyWith({
    bool? isLoading,
    bool? isOtpSent,
    bool? isVerified,
    String? phoneNumber,
    String? errorMessage,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isOtpSent: isOtpSent ?? this.isOtpSent,
      isVerified: isVerified ?? this.isVerified,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    isOtpSent,
    isVerified,
    phoneNumber,
    errorMessage,
  ];
}
