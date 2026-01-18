import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import 'auth_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthEntity>> login(String username, String password);
  Future<Either<Failure, void>> logout();
  // Register is not really supported by FakeStoreAPI (it's a fake post), but we can simulate it.
  Future<Either<Failure, AuthEntity>> register(String username, String password, String email); 
}
