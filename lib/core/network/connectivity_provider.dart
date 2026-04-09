import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connectivity_provider.g.dart';

@Riverpod(keepAlive: true)
Stream<bool> connectivityStatus(Ref ref) {
  return Connectivity().onConnectivityChanged.map((List<ConnectivityResult> results) {

    return !results.contains(ConnectivityResult.none);
  });
}