import 'package:alerts_cv/features/auth/data/models/user_model.dart';
import 'package:alerts_cv/features/auth/data/services/auth_service.dart';
import 'package:alerts_cv/features/auth/domain/entities/user_entity.dart';
import 'package:alerts_cv/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthService _authService;

  AuthRepositoryImpl({required AuthService authService})
    : _authService = authService;

  @override
  UserEntity? get currentUser {
    final user = _authService.currentUser;
    if (user == null) return null;
    return UserModel.fromFirebaseUser(user);
  }

  @override
  Future<UserEntity> signIn({
    required String email,
    required String password,
  }) async {
    final credential = await _authService.signIn(
      email: email,
      password: password,
    );
    return UserModel.fromFirebaseUser(credential.user!);
  }

  @override
  Future<UserEntity> register({
    required String email,
    required String password,
  }) async {
    final credential = await _authService.register(
      email: email,
      password: password,
    );
    return UserModel.fromFirebaseUser(credential.user!);
  }

  @override
  Future<void> signOut() async {
    await _authService.signOut();
  }

  @override
  Future<void> resetPassword({required String email}) async {
    await _authService.resetPassword(email: email);
  }

  @override
  Future<void> resetPasswordFromCurrentPassword({
    required String currentPassword,
    required String newPassword,
    required String email,
  }) async {
    await _authService.resetPasswordFromCurrentPassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
      email: email,
    );
  }

  @override
  Future<void> deleteAccount({
    required String email,
    required String password,
  }) async {
    await _authService.deleteAccount(email: email, password: password);
  }
}
