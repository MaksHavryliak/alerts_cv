import 'package:alerts_cv/features/auth/domain/repositories/auth_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    on<AuthSignIn>(_onAuthSignIn);
    on<AuthRegistered>(_onAuthRegistered);
    on<AuthSignedOut>(_onAuthSignedOut);
    on<AuthPasswordReset>(_onAuthPasswordReset);
    on<AuthChangePasswordRequested>(_onAuthChangePasswordRequested);
    on<AuthDeletedAccount>(_onAuthDeletedAccount);
  }
  Future<void> _onAuthSignIn(AuthSignIn event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await authRepository.signIn(email: event.email, password: event.password);
      emit(
        AuthAuthenticated(
          userName: authRepository.currentUser?.userName ?? '',
          email: authRepository.currentUser?.email ?? '',
        ),
      );
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthRegistered(
    AuthRegistered event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await authRepository.register(
        email: event.email,
        password: event.password,
      );
      emit(
        AuthAuthenticated(
          userName: authRepository.currentUser?.userName ?? '',
          email: authRepository.currentUser?.email ?? '',
        ),
      );
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthSignedOut(
    AuthSignedOut event,
    Emitter<AuthState> emit,
  ) async {
    await authRepository.signOut();
    emit(AuthUnauthenticated());
  }

  Future<void> _onAuthPasswordReset(
    AuthPasswordReset event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await authRepository.resetPassword(email: event.email);
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthChangePasswordRequested(
    AuthChangePasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await authRepository.resetPasswordFromCurrentPassword(
        currentPassword: event.currentPassword,
        newPassword: event.newPassword,
        email: event.email,
      );
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthDeletedAccount(
    AuthDeletedAccount event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await authRepository.deleteAccount(
        email: event.email,
        password: event.password,
      );
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }
}
