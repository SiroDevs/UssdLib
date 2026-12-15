// Package imports:
import 'package:froom/froom.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

// Project imports:
import 'default_ussd_codes.dart';

// Seeds the default codes once, when the database file is first created
Callback seedDefaultsCallback() {
  return Callback(
    onCreate: (database, version) async {
      for (final entry in DefaultUssdCodes.build()) {
        await database.insert(
          'ussd_codes',
          entry.toMap(),
          conflictAlgorithm: sqflite.ConflictAlgorithm.ignore,
        );
      }
    },
  );
}
