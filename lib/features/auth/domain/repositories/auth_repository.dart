import 'package:alerts_cv/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  UserEntity? get currentUser;
  Future<UserEntity> signIn({required String email, required String password});
  Future<UserEntity> register({
    required String email,
    required String password,
  });
  Future<void> signOut();
  Future<void> resetPassword({required String email});
  Future<void> resetPasswordFromCurrentPassword({
    required String currentPassword,
    required String newPassword,
    required String email,
  });
  Future<void> deleteAccount({
    required String email,
    required String password,
  });
}
