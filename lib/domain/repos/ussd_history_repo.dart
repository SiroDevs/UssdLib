// Flutter imports:
import 'package:flutter/foundation.dart';

// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import '../../data/models/ussd/ussd_models.dart';
import '../../data/sources/local/app_database.dart';

// Recorded sessions; listeners are told when the table changes
@lazySingleton
class UssdHistoryRepo {
  UssdHistoryRepo(this._db);

  static const int recentLimit = 50;

  final AppDatabase _db;

  final ValueNotifier<int> revision = ValueNotifier(0);

  Future<List<UssdHistory>> fetchRecent() => _db.ussdHistoryDao.recent(recentLimit);

  Future<void> record(UssdHistory entry) async {
    await _db.ussdHistoryDao.put(entry);
    revision.value++;
  }

  Future<void> clear() async {
    await _db.ussdHistoryDao.clearAll();
    revision.value++;
  }
}
