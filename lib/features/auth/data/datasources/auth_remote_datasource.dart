import 'package:dio/dio.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import 'models/auth_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthModel> login(String username, String password);
  Future<AuthModel> register(String username, String password, String email);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<AuthModel> login(String username, String password) async {
    try {
      final response = await dioClient.dio.post(
        '/auth/login',
        data: {
          'username': username,
          'password': password,
        },
      );
      return AuthModel.fromJson(response.data);
    } on DioException {
      throw ServerException("Failed to login");
    }
  }

  @override
  Future<AuthModel> register(String username, String password, String email) async {
    // FakeStoreAPI doesn't have a real register endpoint that returns a token,
    // it just returns the new user id.
    // For this demo, we will simulate a login call after "registration" to get a token,
    // OR just Mock it return a fake token since the API is fake anyway.
    
    // Simulating a successful registration and returning a fake token for consistency
    await Future.delayed(const Duration(milliseconds: 500)); // Fake network delay
    return const AuthModel(token: "fake_jwt_token_for_demo");
  }
}
