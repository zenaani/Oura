import 'dart:async';
import 'package:chopper/chopper.dart';

import 'package:oura/core/secure_storage/secure_storage_helper.dart';

class AuthInterceptor implements Interceptor {
  final SecureStorageHelper secureStorage;

  AuthInterceptor(this.secureStorage);

  @override
  FutureOr<Response<BodyType>> intercept<BodyType>(Chain<BodyType> chain) async {
    final Request request = chain.request;


    if (request.url.path.contains('/auth/login') || request.url.path.contains('/auth/register')) {
      return chain.proceed(request);
    }

    final token = await secureStorage.getAccessToken();
    
    if (token != null && token.isNotEmpty) {
      final updatedRequest = applyHeader(
        request, 
        'Authorization', 
        'Bearer $token',
      );
      return chain.proceed(updatedRequest);
    }
    
    return chain.proceed(request);
  }
}