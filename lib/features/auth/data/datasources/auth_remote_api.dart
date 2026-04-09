import 'package:chopper/chopper.dart';
part 'auth_remote_api.chopper.dart';

@ChopperApi(baseUrl: '/user')
abstract class AuthRemoteApi extends ChopperService{
  static AuthRemoteApi create([ChopperClient? client]) => _$AuthRemoteApi(client);

  @POST(path: '/login')
  Future<Response> login(@Body() Map<String, dynamic> body);

  @GET(path: '/me')
  Future<Response> fetchProfile(@Header('Authorization') String token);

  @POST(path: '/refresh')
  Future<Response> refreshTokens(@Body() Map<String, dynamic> body);

}