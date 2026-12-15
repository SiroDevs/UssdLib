// Flutter imports:
import 'package:flutter/foundation.dart';

// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import '../../data/models/ussd/ussd_models.dart';
import '../../data/sources/local/app_database.dart';
import '../../data/sources/local/dao/ussd_code_dao.dart';
import '../../data/sources/local/default_ussd_codes.dart';

enum SaveCodeResult { saved, duplicate }

// Saved and default USSD codes; listeners are told when the table changes
@lazySingleton
class UssdCodeRepo {
  UssdCodeRepo(this._db);

  final AppDatabase _db;

  final ValueNotifier<int> revision = ValueNotifier(0);

  UssdCodeDao get _dao => _db.ussdCodeDao;

  int get _now => DateTime.now().millisecondsSinceEpoch;

  void _changed() => revision.value++;

  Future<List<UssdCode>> fetchAll() => _dao.findAll();

  Future<SaveCodeResult> save(UssdCode code) async {
    final existing = await _dao.findByCode(code.code);
    if (existing != null && existing.id != code.id) return SaveCodeResult.duplicate;

    final stamped = code.copyWith(updatedAt: _now);
    if (code.id == null) {
      await _dao.insertCode(stamped);
    } else {
      await _dao.replaceCode(stamped);
    }
    _changed();
    return SaveCodeResult.saved;
  }

  Future<void> delete(UssdCode code) async {
    final id = code.id;
    if (id == null || code.isDefault) return;
    await _dao.deleteCustom(id);
    _changed();
  }

  Future<void> toggleFavorite(UssdCode code) async {
    await _dao.replaceCode(code.copyWith(isFavorite: !code.isFavorite, updatedAt: _now));
    _changed();
  }

  // Brings back missing defaults and resets edited ones, keeping favorites
  Future<void> restoreDefaults() async {
    for (final entry in DefaultUssdCodes.build()) {
      final existing = await _dao.findByCode(entry.code);
      if (existing == null) {
        await _dao.insertCode(entry);
      } else {
        await _dao.replaceCode(
          UssdCode(
            id: existing.id,
            name: entry.name,
            code: entry.code,
            description: entry.description,
            operator: entry.operator,
            isFavorite: existing.isFavorite,
            isDefault: true,
            createdAt: existing.createdAt,
            updatedAt: _now,
          ),
        );
      }
    }
    _changed();
  }
}
