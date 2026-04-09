// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

part of 'category_remote_api.dart';

// **************************************************************************
// ChopperGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
final class _$CategoryRemoteApi extends CategoryRemoteApi {
  _$CategoryRemoteApi([ChopperClient? client]) {
    if (client == null) return;
    this.client = client;
  }

  @override
  final Type definitionType = CategoryRemoteApi;

  @override
  Future<Response<dynamic>> fetchCategories() {
    final Uri $url = Uri.parse('/products/categories');
    final Request $request = Request('GET', $url, client.baseUrl);
    return client.send<dynamic, dynamic>($request);
  }
}
