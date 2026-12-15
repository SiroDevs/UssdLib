// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// **************************************************************************
// FroomGenerator
// **************************************************************************

abstract class $AppDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $AppDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<AppDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FroomAppDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract databaseBuilder(String name) =>
      _$AppDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$AppDatabaseBuilder(null);
}

class _$AppDatabaseBuilder implements $AppDatabaseBuilderContract {
  _$AppDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $AppDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<AppDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$AppDatabase();
    database.database = await database.open(path, _migrations, _callback);
    return database;
  }
}

class _$AppDatabase extends AppDatabase {
  _$AppDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  UssdCodeDao? _ussdCodeDaoInstance;

  UssdHistoryDao? _ussdHistoryDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
          database,
          startVersion,
          endVersion,
          migrations,
        );

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
          'CREATE TABLE IF NOT EXISTS `ussd_codes` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `name` TEXT NOT NULL, `code` TEXT NOT NULL, `description` TEXT, `operator` TEXT, `isFavorite` INTEGER NOT NULL, `isDefault` INTEGER NOT NULL, `createdAt` INTEGER NOT NULL, `updatedAt` INTEGER NOT NULL)',
        );
        await database.execute(
          'CREATE TABLE IF NOT EXISTS `ussd_history` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `ussdCode` TEXT NOT NULL, `name` TEXT, `simSubscriptionId` INTEGER, `operator` TEXT, `executedAt` INTEGER NOT NULL, `status` TEXT NOT NULL, `sessionReference` TEXT)',
        );
        await database.execute(
          'CREATE UNIQUE INDEX `index_ussd_codes_code` ON `ussd_codes` (`code`)',
        );

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  UssdCodeDao get ussdCodeDao {
    return _ussdCodeDaoInstance ??= _$UssdCodeDao(database, changeListener);
  }

  @override
  UssdHistoryDao get ussdHistoryDao {
    return _ussdHistoryDaoInstance ??= _$UssdHistoryDao(
      database,
      changeListener,
    );
  }
}

class _$UssdCodeDao extends UssdCodeDao {
  _$UssdCodeDao(this.database, this.changeListener)
    : _queryAdapter = QueryAdapter(database),
      _ussdCodeInsertionAdapter = InsertionAdapter(
        database,
        'ussd_codes',
        (UssdCode item) => <String, Object?>{
          'id': item.id,
          'name': item.name,
          'code': item.code,
          'description': item.description,
          'operator': item.operator,
          'isFavorite': item.isFavorite ? 1 : 0,
          'isDefault': item.isDefault ? 1 : 0,
          'createdAt': item.createdAt,
          'updatedAt': item.updatedAt,
        },
      );

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<UssdCode> _ussdCodeInsertionAdapter;

  @override
  Future<List<UssdCode>> findAll() async {
    return _queryAdapter.queryList(
      'SELECT * FROM ussd_codes ORDER BY isDefault DESC, name COLLATE NOCASE ASC',
      mapper: (Map<String, Object?> row) => UssdCode(
        id: row['id'] as int?,
        name: row['name'] as String,
        code: row['code'] as String,
        description: row['description'] as String?,
        operator: row['operator'] as String?,
        isFavorite: (row['isFavorite'] as int) != 0,
        isDefault: (row['isDefault'] as int) != 0,
        createdAt: row['createdAt'] as int,
        updatedAt: row['updatedAt'] as int,
      ),
    );
  }

  @override
  Future<UssdCode?> findByCode(String code) async {
    return _queryAdapter.query(
      'SELECT * FROM ussd_codes WHERE code = ?1 LIMIT 1',
      mapper: (Map<String, Object?> row) => UssdCode(
        id: row['id'] as int?,
        name: row['name'] as String,
        code: row['code'] as String,
        description: row['description'] as String?,
        operator: row['operator'] as String?,
        isFavorite: (row['isFavorite'] as int) != 0,
        isDefault: (row['isDefault'] as int) != 0,
        createdAt: row['createdAt'] as int,
        updatedAt: row['updatedAt'] as int,
      ),
      arguments: [code],
    );
  }

  @override
  Future<void> deleteCustom(int id) async {
    await _queryAdapter.queryNoReturn(
      'DELETE FROM ussd_codes WHERE id = ?1 AND isDefault = 0',
      arguments: [id],
    );
  }

  @override
  Future<void> insertCode(UssdCode code) async {
    await _ussdCodeInsertionAdapter.insert(code, OnConflictStrategy.abort);
  }

  @override
  Future<void> replaceCode(UssdCode code) async {
    await _ussdCodeInsertionAdapter.insert(code, OnConflictStrategy.replace);
  }
}

class _$UssdHistoryDao extends UssdHistoryDao {
  _$UssdHistoryDao(this.database, this.changeListener)
    : _queryAdapter = QueryAdapter(database),
      _ussdHistoryInsertionAdapter = InsertionAdapter(
        database,
        'ussd_history',
        (UssdHistory item) => <String, Object?>{
          'id': item.id,
          'ussdCode': item.ussdCode,
          'name': item.name,
          'simSubscriptionId': item.simSubscriptionId,
          'operator': item.operator,
          'executedAt': item.executedAt,
          'status': item.status,
          'sessionReference': item.sessionReference,
        },
      );

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<UssdHistory> _ussdHistoryInsertionAdapter;

  @override
  Future<List<UssdHistory>> recent(int limit) async {
    return _queryAdapter.queryList(
      'SELECT * FROM ussd_history ORDER BY executedAt DESC LIMIT ?1',
      mapper: (Map<String, Object?> row) => UssdHistory(
        id: row['id'] as int?,
        ussdCode: row['ussdCode'] as String,
        name: row['name'] as String?,
        simSubscriptionId: row['simSubscriptionId'] as int?,
        operator: row['operator'] as String?,
        executedAt: row['executedAt'] as int,
        status: row['status'] as String,
        sessionReference: row['sessionReference'] as String?,
      ),
      arguments: [limit],
    );
  }

  @override
  Future<void> clearAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM ussd_history');
  }

  @override
  Future<void> put(UssdHistory entry) async {
    await _ussdHistoryInsertionAdapter.insert(entry, OnConflictStrategy.abort);
  }
}
