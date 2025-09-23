import 'package:connectivity_plus/connectivity_plus.dart';

abstract interface class InternetChecker {
  Future<bool> isConnected();
}

class InternetCheckerImpl implements InternetChecker {
  final Connectivity connectivity;

  InternetCheckerImpl({
    required this.connectivity,
  });

  @override
  Future<bool> isConnected() async {
    final result = await connectivity.checkConnectivity();

    if (result.contains(ConnectivityResult.none)) {
      return false;
    }

    return true;
  }
}
