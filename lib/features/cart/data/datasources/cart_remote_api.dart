import 'package:chopper/chopper.dart';

part 'cart_remote_api.chopper.dart';

@ChopperApi(baseUrl: '/carts')
abstract class CartRemoteApi extends ChopperService {
  static CartRemoteApi create([ChopperClient? client]) => _$CartRemoteApi(client);

  @GET(path: '/user/{userId}')
  Future<Response> fetchUserCart(@Path('userId') int userId);

  @POST(path: '/add')
  Future<Response> addToCart(@Body() Map<String, dynamic> body);

  @PUT(path: '/{cartId}')
  Future<Response> updateCartQuantity(@Path('cartId') int cartId, @Body() Map<String, dynamic> body);

  @DELETE(path: '/{cartId}')
  Future<Response> deleteCart(@Path('cartId') int cartId);
}