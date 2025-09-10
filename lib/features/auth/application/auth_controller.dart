import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/user.dart';
import '../infrastructure/firebase_auth_repo.dart';

part 'auth_controller.g.dart';

@riverpod
class AuthController extends _$AuthController {
  @override
  User? build() {
    final authRepo = ref.watch(firebaseAuthRepoProvider);
    return authRepo.currentUser;
  }

  Future<void> signOut() async {
    final authRepo = ref.read(firebaseAuthRepoProvider);
    await authRepo.signOut();
    state = null;
  }

  Future<void> refreshUser() async {
    final authRepo = ref.read(firebaseAuthRepoProvider);
    state = authRepo.currentUser;
  }
}

@riverpod
Stream<User?> authStateChanges(AuthStateChangesRef ref) {
  final authRepo = ref.watch(firebaseAuthRepoProvider);
  return authRepo.authStateChanges;
}
