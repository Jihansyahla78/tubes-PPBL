import 'package:sqflite_common/sqflite.dart';

import 'database_factory_platform.dart';

Future<void> initDatabaseFactory() async {
  databaseFactory = createPlatformDatabaseFactory();
}
