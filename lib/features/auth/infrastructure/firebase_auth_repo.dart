import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../auth/domain/user.dart';
import '../../auth/domain/auth_failure.dart';

part 'firebase_auth_repo.g.dart';

@riverpod
FirebaseAuthRepo firebaseAuthRepo(FirebaseAuthRepoRef ref) {
  return FirebaseAuthRepo(
    firebase_auth.FirebaseAuth.instance,
    FirebaseFirestore.instance,
  );
}

class FirebaseAuthRepo {
  final firebase_auth.FirebaseAuth _firebaseAuth;
  // final FirebaseFirestore _firestore; // Will be used in future for user data

  FirebaseAuthRepo(this._firebaseAuth, FirebaseFirestore _);

  Stream<User?> get authStateChanges {
    return _firebaseAuth.authStateChanges().asyncMap((firebaseUser) async {
      if (firebaseUser == null) return null;
      return await _getUserFromFirebaseUser(firebaseUser);
    });
  }

  User? get currentUser {
    final firebaseUser = _firebaseAuth.currentUser;
    if (firebaseUser == null) return null;
    // For now, return a basic user - in real implementation, fetch from Firestore
    return User(
      id: firebaseUser.uid,
      email: firebaseUser.email ?? '',
      role: UserRole.staff, // Default role, should be fetched from Firestore
      displayName: firebaseUser.displayName,
      photoUrl: firebaseUser.photoURL,
      isEmailVerified: firebaseUser.emailVerified,
    );
  }

  Future<User?> _getUserFromFirebaseUser(firebase_auth.User firebaseUser) async {
    try {
      // In a real implementation, fetch user data from Firestore
      // For now, return basic user data
      return User(
        id: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        role: UserRole.staff, // Should be fetched from Firestore
        displayName: firebaseUser.displayName,
        photoUrl: firebaseUser.photoURL,
        isEmailVerified: firebaseUser.emailVerified,
      );
    } catch (e) {
      return null;
    }
  }

  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  Future<User?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) return null;
      return await _getUserFromFirebaseUser(credential.user!);
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthException(e);
    } catch (e) {
      throw const AuthFailure.unknown('An unexpected error occurred');
    }
  }

  AuthFailure _mapFirebaseAuthException(firebase_auth.FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return const AuthFailure.userNotFound();
      case 'wrong-password':
        return const AuthFailure.wrongPassword();
      case 'invalid-email':
        return const AuthFailure.invalidEmail();
      case 'user-disabled':
        return const AuthFailure.userDisabled();
      case 'too-many-requests':
        return const AuthFailure.tooManyRequests();
      case 'network-request-failed':
        return const AuthFailure.networkError();
      default:
        return AuthFailure.unknown(e.message ?? 'Authentication failed');
    }
  }
}
