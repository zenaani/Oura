

import 'package:oura/features/auth/domain/entities/auth_token.dart';

sealed class AuthStatus {
  const AuthStatus();
}

class AuthInitial extends AuthStatus {
  const AuthInitial();
}

class Authenticated extends AuthStatus {
  final AuthToken user; 
  const Authenticated(this.user);
}

class Unauthenticated extends AuthStatus {
  final String? errorMessage;
  const Unauthenticated({this.errorMessage});
}