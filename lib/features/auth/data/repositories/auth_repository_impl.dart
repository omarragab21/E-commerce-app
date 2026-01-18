import 'package:fpdart/fpdart.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/dio_client.dart';
import '../../domain/entities/auth_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, AuthEntity>> login(String username, String password) async {
    try {
      final remoteAuth = await remoteDataSource.login(username, password);
      return Right(remoteAuth);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return const Left(ServerFailure("Unexpected Error"));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    // Local storage clearing would happen here
    return const Right(null);
  }

    @override
  Future<Either<Failure, AuthEntity>> register(String username, String password, String email) async {
    try {
      final remoteAuth = await remoteDataSource.register(username, password, email);
      return Right(remoteAuth);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return const Left(ServerFailure("Unexpected Error"));
    }
  }
}
