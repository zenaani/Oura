// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

part of 'profile_remote_api.dart';

// **************************************************************************
// ChopperGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
final class _$ProfileRemoteApi extends ProfileRemoteApi {
  _$ProfileRemoteApi([ChopperClient? client]) {
    if (client == null) return;
    this.client = client;
  }

  @override
  final Type definitionType = ProfileRemoteApi;

  @override
  Future<Response<dynamic>> fetchProfile() {
    final Uri $url = Uri.parse('/user/me');
    final Request $request = Request('GET', $url, client.baseUrl);
    return client.send<dynamic, dynamic>($request);
  }
}
