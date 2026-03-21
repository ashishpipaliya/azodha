import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:injectable/injectable.dart';

@module
abstract class InternetConnectionModule {
  @lazySingleton
  InternetConnection get internetConnection => InternetConnection();
}

abstract class ConnectivityService {
  Future<bool> get isConnected;
  Stream<InternetStatus> get onStatusChange;
}

@LazySingleton(as: ConnectivityService)
class ConnectivityServiceImpl implements ConnectivityService {
  final InternetConnection _connectionChecker;

  ConnectivityServiceImpl(this._connectionChecker);

  @override
  Future<bool> get isConnected => _connectionChecker.hasInternetAccess;

  /// We will use this to sync local changes to backend when network is intrupted and restored back
  @override
  Stream<InternetStatus> get onStatusChange =>
      _connectionChecker.onStatusChange;
}
