import 'package:chopper/chopper.dart';

part 'category_remote_api.chopper.dart';

@ChopperApi(baseUrl: '/products')
abstract class CategoryRemoteApi extends ChopperService {
  static CategoryRemoteApi create([ChopperClient? client]) => _$CategoryRemoteApi(client);

  @GET(path: '/categories')
  Future<Response> fetchCategories();
}