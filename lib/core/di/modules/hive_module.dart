import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

@module
abstract class HiveModule {
  @preResolve
  @singleton
  Future<HiveInterface> get hive async {
    final appDocDir = await getApplicationDocumentsDirectory();
    Hive.init(appDocDir.path);
    return Hive;
  }
}
