// Package imports:
import 'package:froom/froom.dart';

// Project imports:
import '../../../models/ussd/ussd_models.dart';

@dao
abstract class UssdHistoryDao {
  @Query('SELECT * FROM ussd_history ORDER BY executedAt DESC LIMIT :limit')
  Future<List<UssdHistory>> recent(int limit);

  @Insert(onConflict: OnConflictStrategy.abort)
  Future<void> put(UssdHistory entry);

  @Query('DELETE FROM ussd_history')
  Future<void> clearAll();
}
