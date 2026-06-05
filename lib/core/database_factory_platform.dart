import 'package:sqflite_common/sqlite_api.dart';

import 'database_factory_native.dart'
    if (dart.library.html) 'database_factory_web.dart';

DatabaseFactory createPlatformDatabaseFactory() => getPlatformDatabaseFactory();
