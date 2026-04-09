import 'package:chopper/chopper.dart';
part 'profile_remote_api.chopper.dart';

@ChopperApi(baseUrl: '/user')
abstract class ProfileRemoteApi extends ChopperService{
  static ProfileRemoteApi create([ChopperClient? client]) => _$ProfileRemoteApi(client);

  @GET(path: '/me')
  Future<Response> fetchProfile();

}