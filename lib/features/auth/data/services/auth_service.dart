import 'package:alerts_cv/core/exceptions/auth_exception.dart';
import 'package:firebase_auth/firebase_auth.dart';


class AuthService {
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  User? get currentUser => firebaseAuth.currentUser;

  Stream<User?> get authStateChanges => firebaseAuth.authStateChanges();

  AuthException _handleFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return const AuthException('Користувача з таким email не знайдено');
      case 'wrong-password':
        return const AuthException('Невірний пароль');
      case 'email-already-in-use':
        return const AuthException('Email вже використовується');
      case 'invalid-email':
        return const AuthException('Невірний формат email');
      case 'weak-password':
        return const AuthException('Пароль занадто слабкий');
      case 'user-disabled':
        return const AuthException('Акаунт заблоковано');
      case 'too-many-requests':
        return const AuthException('Забагато спроб. Спробуйте пізніше');
      case 'network-request-failed':
        return const AuthException('Помилка мережі. Перевірте підключення');
      case 'requires-recent-login':
        return const AuthException('Потрібна повторна авторизація');
      default:
        return AuthException('Помилка авторизації: ${e.message}');
    }
  }

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    try {
      return await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseError(e);
    }
  }

  Future<UserCredential> register({
    required String email,
    required String password,
  }) async {
    try {
      return await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseError(e);
    }
  }

  Future<void> signOut() async {
    try {
      await firebaseAuth.signOut();
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseError(e);
    }
  }

  Future<void> resetPassword({required String email}) async {
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseError(e);
    }
  }
}