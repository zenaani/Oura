// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

part of 'cart_remote_api.dart';

// **************************************************************************
// ChopperGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
final class _$CartRemoteApi extends CartRemoteApi {
  _$CartRemoteApi([ChopperClient? client]) {
    if (client == null) return;
    this.client = client;
  }

  @override
  final Type definitionType = CartRemoteApi;

  @override
  Future<Response<dynamic>> fetchUserCart(int userId) {
    final Uri $url = Uri.parse('/carts/user/${userId}');
    final Request $request = Request('GET', $url, client.baseUrl);
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> addToCart(Map<String, dynamic> body) {
    final Uri $url = Uri.parse('/carts/add');
    final $body = body;
    final Request $request = Request('POST', $url, client.baseUrl, body: $body);
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> updateCartQuantity(
    int cartId,
    Map<String, dynamic> body,
  ) {
    final Uri $url = Uri.parse('/carts/${cartId}');
    final $body = body;
    final Request $request = Request('PUT', $url, client.baseUrl, body: $body);
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> deleteCart(int cartId) {
    final Uri $url = Uri.parse('/carts/${cartId}');
    final Request $request = Request('DELETE', $url, client.baseUrl);
    return client.send<dynamic, dynamic>($request);
  }
}
