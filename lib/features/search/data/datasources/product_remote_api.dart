import 'package:chopper/chopper.dart';
part 'product_remote_api.chopper.dart';

@ChopperApi(baseUrl: '/products')
abstract class ProductRemoteApi extends ChopperService{

  static ProductRemoteApi create([ChopperClient? client]) => _$ProductRemoteApi(client);

  @GET()
  Future<Response> fetchProducts(
    @Query('skip') int skip, 
    @Query('limit') int limit,
  );

  @GET(path: '/search')
  Future<Response> searchProducts(@Query('q') String query);

  @GET(path: '/category/{category}')
  Future<Response> fetchProductsByCategory(@Path('category') String category);

  @GET(path: '/{id}')
  Future<Response> fetchProductDetails(@Path('id') int id);
}