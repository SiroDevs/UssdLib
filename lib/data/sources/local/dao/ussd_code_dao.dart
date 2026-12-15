// Package imports:
import 'package:froom/froom.dart';

// Project imports:
import '../../../models/ussd/ussd_models.dart';

@dao
abstract class UssdCodeDao {
  @Query('SELECT * FROM ussd_codes ORDER BY isDefault DESC, name COLLATE NOCASE ASC')
  Future<List<UssdCode>> findAll();

  @Query('SELECT * FROM ussd_codes WHERE code = :code LIMIT 1')
  Future<UssdCode?> findByCode(String code);

  @Insert(onConflict: OnConflictStrategy.abort)
  Future<void> insertCode(UssdCode code);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> replaceCode(UssdCode code);

  @Query('DELETE FROM ussd_codes WHERE id = :id AND isDefault = 0')
  Future<void> deleteCustom(int id);
}
