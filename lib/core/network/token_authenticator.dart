import 'dart:async';
import 'package:chopper/chopper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oura/core/secure_storage/secure_storage_helper.dart';
import 'package:oura/core/network/api_client.dart';
import 'package:oura/features/auth/data/datasources/auth_remote_api.dart';

class TokenAuthenticator implements Authenticator {
  final Ref ref;

  TokenAuthenticator(this.ref);

  @override
  AuthenticationCallback? get onAuthenticationSuccessful => null;

  @override
  AuthenticationCallback? get onAuthenticationFailed => null;

  @override
  FutureOr<Request?> authenticate(Request request, Response response, [Request? originalRequest]) async {
    if (response.statusCode == 401) {
      final secureStorage = ref.read(secureStorageHelperProvider);
      final currentRefreshToken = await secureStorage.getRefreshToken();
      
      if (currentRefreshToken != null) {
        try {

          final authApi = ref.read(apiClientProvider).getService<AuthRemoteApi>();
          
          final refreshResponse = await authApi.refreshTokens({
            'refreshToken': currentRefreshToken,
            'expiresInMins': 30,
          });

          if (refreshResponse.isSuccessful && refreshResponse.body != null) {
            final body = refreshResponse.body as Map<String, dynamic>;
            final newAccessToken = body['token'] ?? body['accessToken'];
            final newRefreshToken = body['refreshToken'];

            if (newAccessToken != null && newRefreshToken != null) {
              await secureStorage.saveTokens(
                accessToken: newAccessToken,
                refreshToken: newRefreshToken,
              );


              return applyHeader(request, 'Authorization', 'Bearer $newAccessToken');
            }
          }
        } catch (e) {

        }
      }


      await secureStorage.deleteTokens();
    }

    return null;
  }
}
