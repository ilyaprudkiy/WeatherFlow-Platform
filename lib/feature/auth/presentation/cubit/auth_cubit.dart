import 'package:bloc/bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:weather_app/feature/auth/domain/use_cases/auth_use_cases.dart';

abstract class AuthState {}

class LoadingState extends AuthState {}

class AuthorizedState extends AuthState {}

class NotAuthorizedState extends AuthState {}

class UnknownState extends AuthState {}

class ErrorState extends AuthState {
  final String message;
  final String debugMessage;

  ErrorState(this.message, this.debugMessage);
}

class AuthCubit extends Cubit<AuthState> {
  final AuthUseCase useCase;

  AuthCubit(this.useCase) : super(UnknownState()) {
    Future.microtask(_onState);
  }

  Session? _getSession() {
    final session = useCase.getCurrentSession();
    return session;
  }

  void _onState() async {
    try {
      final session = _getSession();
      if (session != null) {
        emit(AuthorizedState());
      } else {
        emit(NotAuthorizedState());
      }
    } catch (_) {
      emit(ErrorState('Error', 'AuthCubit.onState'));
    }
  }

  Future<void> signUp(
    String email,
    String password,
    String repeatPassword,
  ) async {
    emit(LoadingState());
    final res = await useCase.signUp(
      password: password,
      email: email,
      repeatPassword: repeatPassword,
    );
    res.fold(
      (failure) => emit(ErrorState(failure.message, 'AuthCubit.signUp')),
      (_) => emit(AuthorizedState()),
    );
  }

  Future<void> login(String email, String password) async {
    emit(LoadingState());
    final res = await useCase.login(password: password, email: email);
    res.fold(
      (failure) => emit(ErrorState(failure.message, 'AuthCubit.login')),
      (_) => emit(AuthorizedState()),
    );
  }

  Future<void> logout() async {
    final session = _getSession();
    if (session != null) {
      final res = await useCase.logout();
      res.fold(
        (failure) => emit(ErrorState(failure.message, 'AuthCubit.logout')),
        (_) => emit(NotAuthorizedState()),
      );
    }
  }
}
