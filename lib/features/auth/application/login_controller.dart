import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/auth_failure.dart';
import '../domain/user.dart';
import '../infrastructure/firebase_auth_repo.dart';
import 'auth_controller.dart';

part 'login_controller.g.dart';
part 'login_controller.freezed.dart';

@riverpod
class LoginController extends _$LoginController {
  @override
  LoginState build() {
    return const LoginState.idle();
  }

  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    state = const LoginState.submitting();

    try {
      final authRepo = ref.read(firebaseAuthRepoProvider);
      final user = await authRepo.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (user != null) {
        // Refresh the auth state after successful login
        ref.read(authControllerProvider.notifier).refreshUser();
        state = LoginState.success(user);
      } else {
        state = const LoginState.failure(AuthFailure.unknown('Sign in failed'));
      }
    } on AuthFailure catch (failure) {
      state = LoginState.failure(failure);
    } catch (e) {
      state = LoginState.failure(
        AuthFailure.unknown('An unexpected error occurred: $e'),
      );
    }
  }

  void reset() {
    state = const LoginState.idle();
  }
}

@riverpod
class AuthState extends _$AuthState {
  @override
  User? build() {
    final authRepo = ref.watch(firebaseAuthRepoProvider);
    return authRepo.currentUser;
  }
}

@riverpod
Stream<User?> authStateChanges(AuthStateChangesRef ref) {
  final authRepo = ref.watch(firebaseAuthRepoProvider);
  return authRepo.authStateChanges;
}

@freezed
class LoginState with _$LoginState {
  const factory LoginState.idle() = _Idle;
  const factory LoginState.submitting() = _Submitting;
  const factory LoginState.success(User user) = _Success;
  const factory LoginState.failure(AuthFailure failure) = _Failure;

  const LoginState._();

  bool get isIdle => this is _Idle;
  bool get isSubmitting => this is _Submitting;
  bool get isSuccess => this is _Success;
  bool get isFailure => this is _Failure;

  User? get user => whenOrNull(success: (user) => user);
  AuthFailure? get failure => whenOrNull(failure: (failure) => failure);
}
