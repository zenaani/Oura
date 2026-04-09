import 'package:chopper/chopper.dart';
import 'package:oura/core/constants/app_constants.dart';
import 'package:oura/core/secure_storage/secure_storage_helper.dart';
import 'package:oura/core/network/auth_interceptor.dart';
import 'package:oura/core/network/token_authenticator.dart';
import 'package:oura/features/auth/data/datasources/auth_remote_api.dart';
import 'package:oura/features/cart/data/datasources/cart_remote_api.dart';
import 'package:oura/features/home/data/datasources/category_remote_api.dart';
import 'package:oura/features/search/data/datasources/product_remote_api.dart';
import 'package:oura/features/profile/data/datasources/profile_remote_api.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'api_client.g.dart';

@Riverpod(keepAlive: true)
ChopperClient apiClient(Ref ref) {
  final secureStorage = ref.watch(secureStorageHelperProvider);
  
  return ChopperClient(
    baseUrl: Uri.parse(AppConstants.baseUrl),
    services: [
      ProductRemoteApi.create(),
      AuthRemoteApi.create(),
      CategoryRemoteApi.create(),
      ProfileRemoteApi.create(),
      CartRemoteApi.create()
    ],
    converter: const JsonConverter(),
    interceptors: [
      AuthInterceptor(secureStorage),
      HttpLoggingInterceptor()
    ],
    authenticator: TokenAuthenticator(ref),
  );
}