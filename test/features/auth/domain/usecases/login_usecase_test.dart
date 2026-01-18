import 'package:dartz/dartz.dart'; // Using dartz or fpdart? Check pubspec. Wait, I used fpdart. 
// Correct import for fpdart:
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ecommerce_app/features/auth/domain/entities/auth_entity.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:ecommerce_app/core/error/failure.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late LoginUseCase usecase;
  late MockAuthRepository mockAuthRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    usecase = LoginUseCase(mockAuthRepository);
  });

  const tUsername = 'testuser';
  const tPassword = 'password';
  const tAuthEntity = AuthEntity(token: 'test_token');

  test('should get token from the repository when login is successful', () async {
    // arrange
    when(() => mockAuthRepository.login(any(), any()))
        .thenAnswer((_) async => const Right(tAuthEntity));
    
    // act
    final result = await usecase(const LoginParams(username: tUsername, password: tPassword));
    
    // assert
    expect(result, const Right(tAuthEntity));
    verify(() => mockAuthRepository.login(tUsername, tPassword));
    verifyNoMoreInteractions(mockAuthRepository);
  });

  test('should return a failure when login fails', () async {
    // arrange
    when(() => mockAuthRepository.login(any(), any()))
        .thenAnswer((_) async => const Left(ServerFailure('Login Failed')));
    
    // act
    final result = await usecase(const LoginParams(username: tUsername, password: tPassword));
    
    // assert
    expect(result, const Left(ServerFailure('Login Failed')));
    verify(() => mockAuthRepository.login(tUsername, tPassword));
    verifyNoMoreInteractions(mockAuthRepository);
  });
}
