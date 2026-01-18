import 'package:equatable/equatable.dart';

class AuthEntity extends Equatable {
  final String token;
  // We can add user info here if returned by the API, but FakeStore only returns a token for login.
  // For simplicity and Clean Architecture demonstration, we'll stick to what the API gives or needed domain data.

  const AuthEntity({required this.token});

  @override
  List<Object?> get props => [token];
}
