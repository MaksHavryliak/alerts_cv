part of 'auth_bloc.dart';
abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}
class AuthCheckRequested extends AuthEvent {}
class AuthSignIn extends AuthEvent {
  final String email;
  final String password;
  AuthSignIn({required this.email, required this.password});
  @override
  List<Object?> get props => [email, password];
}
class AuthRegistered extends AuthEvent {
  final String email;
  final String password;
  AuthRegistered({required this.email, required this.password});
  @override
  List<Object?> get props => [email, password];
}
class AuthSignedOut extends AuthEvent {}
class AuthPasswordReset extends AuthEvent {
  final String email;
  AuthPasswordReset({required this.email});
  @override
  List<Object?> get props => [email];
}
class AuthDeletedAccount extends AuthEvent {
  final String email;
  final String password;
  AuthDeletedAccount({required this.email, required this.password});
  @override
  List<Object?> get props => [email, password];
}
class AuthUpdatedUsername extends AuthEvent {
  final String userName;
  AuthUpdatedUsername({required this.userName});
  @override
  List<Object?> get props => [userName];
}
class AuthChangePasswordRequested extends AuthEvent {
  final String currentPassword;
  final String newPassword;
  final String email;
  AuthChangePasswordRequested({
    required this.currentPassword,
    required this.newPassword,
    required this.email,
  });
  @override
  List<Object?> get props => [currentPassword, newPassword, email];
}