import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/auth_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;

  AuthCubit({required this.loginUseCase, required this.registerUseCase}) : super(AuthInitial());

  Future<void> login(String username, String password) async {
    emit(AuthLoading());
    final result = await loginUseCase(LoginParams(username: username, password: password));
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (auth) => emit(AuthAuthenticated(auth)),
    );
  }

  Future<void> register(String username, String password, String email) async {
    emit(AuthLoading());
    final result = await registerUseCase(RegisterParams(username: username, password: password, email: email));
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (auth) => emit(AuthAuthenticated(auth)),
    );
  }

  void logout() {
    // Call logout usecase if needed for cleanup
    emit(AuthInitial());
  }
}
