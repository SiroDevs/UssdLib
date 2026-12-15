// Dart imports:
import 'dart:async';

// Package imports:
import 'package:froom/froom.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

// Project imports:
import '../../models/ussd/ussd_models.dart';
import 'dao/ussd_code_dao.dart';
import 'dao/ussd_history_dao.dart';

part 'app_database.g.dart';

@Database(version: 1, entities: [UssdCode, UssdHistory])
abstract class AppDatabase extends FroomDatabase {
  UssdCodeDao get ussdCodeDao;
  UssdHistoryDao get ussdHistoryDao;
}
