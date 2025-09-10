import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_failure.freezed.dart';

@freezed
class AuthFailure with _$AuthFailure {
  const factory AuthFailure.wrongPassword() = WrongPassword;
  const factory AuthFailure.userNotFound() = UserNotFound;
  const factory AuthFailure.invalidEmail() = InvalidEmail;
  const factory AuthFailure.networkError() = NetworkError;
  const factory AuthFailure.tooManyRequests() = TooManyRequests;
  const factory AuthFailure.userDisabled() = UserDisabled;
  const factory AuthFailure.unknown(String message) = Unknown;

  const AuthFailure._();

  String get message {
    return when(
      wrongPassword: () => 'Incorrect email or password. Try again.',
      userNotFound: () => 'No account found for that email.',
      invalidEmail: () => 'Please enter a valid email address.',
      networkError: () => 'Network issue. Please retry.',
      tooManyRequests: () => 'Too many attempts. Please try again later.',
      userDisabled: () => 'This account has been disabled.',
      unknown: (message) => message,
    );
  }
}
