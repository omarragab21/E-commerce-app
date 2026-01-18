import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/auth_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase implements UseCase<AuthEntity, RegisterParams> {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  @override
  Future<Either<Failure, AuthEntity>> call(RegisterParams params) async {
    return await repository.register(params.username, params.password, params.email);
  }
}

class RegisterParams extends Equatable {
  final String username;
  final String password;
  final String email;

  const RegisterParams({required this.username, required this.password, required this.email});

  @override
  List<Object> get props => [username, password, email];
}
