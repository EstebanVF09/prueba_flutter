// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_countries.dart';

// ignore_for_file: type=lint
class $FavoriteCountriesTable extends FavoriteCountries
    with TableInfo<$FavoriteCountriesTable, FavoriteCountry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoriteCountriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _countryNameMeta = const VerificationMeta(
    'countryName',
  );
  @override
  late final GeneratedColumn<String> countryName = GeneratedColumn<String>(
    'country_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, countryName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite_countries';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavoriteCountry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('country_name')) {
      context.handle(
        _countryNameMeta,
        countryName.isAcceptableOrUnknown(
          data['country_name']!,
          _countryNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_countryNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FavoriteCountry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteCountry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      countryName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country_name'],
      )!,
    );
  }

  @override
  $FavoriteCountriesTable createAlias(String alias) {
    return $FavoriteCountriesTable(attachedDatabase, alias);
  }
}

class FavoriteCountry extends DataClass implements Insertable<FavoriteCountry> {
  final int id;
  final String countryName;
  const FavoriteCountry({required this.id, required this.countryName});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['country_name'] = Variable<String>(countryName);
    return map;
  }

  FavoriteCountriesCompanion toCompanion(bool nullToAbsent) {
    return FavoriteCountriesCompanion(
      id: Value(id),
      countryName: Value(countryName),
    );
  }

  factory FavoriteCountry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteCountry(
      id: serializer.fromJson<int>(json['id']),
      countryName: serializer.fromJson<String>(json['countryName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'countryName': serializer.toJson<String>(countryName),
    };
  }

  FavoriteCountry copyWith({int? id, String? countryName}) => FavoriteCountry(
    id: id ?? this.id,
    countryName: countryName ?? this.countryName,
  );
  FavoriteCountry copyWithCompanion(FavoriteCountriesCompanion data) {
    return FavoriteCountry(
      id: data.id.present ? data.id.value : this.id,
      countryName: data.countryName.present
          ? data.countryName.value
          : this.countryName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteCountry(')
          ..write('id: $id, ')
          ..write('countryName: $countryName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, countryName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteCountry &&
          other.id == this.id &&
          other.countryName == this.countryName);
}

class FavoriteCountriesCompanion extends UpdateCompanion<FavoriteCountry> {
  final Value<int> id;
  final Value<String> countryName;
  const FavoriteCountriesCompanion({
    this.id = const Value.absent(),
    this.countryName = const Value.absent(),
  });
  FavoriteCountriesCompanion.insert({
    this.id = const Value.absent(),
    required String countryName,
  }) : countryName = Value(countryName);
  static Insertable<FavoriteCountry> custom({
    Expression<int>? id,
    Expression<String>? countryName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (countryName != null) 'country_name': countryName,
    });
  }

  FavoriteCountriesCompanion copyWith({
    Value<int>? id,
    Value<String>? countryName,
  }) {
    return FavoriteCountriesCompanion(
      id: id ?? this.id,
      countryName: countryName ?? this.countryName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (countryName.present) {
      map['country_name'] = Variable<String>(countryName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteCountriesCompanion(')
          ..write('id: $id, ')
          ..write('countryName: $countryName')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FavoriteCountriesTable favoriteCountries =
      $FavoriteCountriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [favoriteCountries];
}

typedef $$FavoriteCountriesTableCreateCompanionBuilder =
    FavoriteCountriesCompanion Function({
      Value<int> id,
      required String countryName,
    });
typedef $$FavoriteCountriesTableUpdateCompanionBuilder =
    FavoriteCountriesCompanion Function({
      Value<int> id,
      Value<String> countryName,
    });

class $$FavoriteCountriesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoriteCountriesTable> {
  $$FavoriteCountriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get countryName => $composableBuilder(
    column: $table.countryName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoriteCountriesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoriteCountriesTable> {
  $$FavoriteCountriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get countryName => $composableBuilder(
    column: $table.countryName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoriteCountriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoriteCountriesTable> {
  $$FavoriteCountriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get countryName => $composableBuilder(
    column: $table.countryName,
    builder: (column) => column,
  );
}

class $$FavoriteCountriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoriteCountriesTable,
          FavoriteCountry,
          $$FavoriteCountriesTableFilterComposer,
          $$FavoriteCountriesTableOrderingComposer,
          $$FavoriteCountriesTableAnnotationComposer,
          $$FavoriteCountriesTableCreateCompanionBuilder,
          $$FavoriteCountriesTableUpdateCompanionBuilder,
          (
            FavoriteCountry,
            BaseReferences<
              _$AppDatabase,
              $FavoriteCountriesTable,
              FavoriteCountry
            >,
          ),
          FavoriteCountry,
          PrefetchHooks Function()
        > {
  $$FavoriteCountriesTableTableManager(
    _$AppDatabase db,
    $FavoriteCountriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoriteCountriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoriteCountriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoriteCountriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> countryName = const Value.absent(),
              }) =>
                  FavoriteCountriesCompanion(id: id, countryName: countryName),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String countryName,
              }) => FavoriteCountriesCompanion.insert(
                id: id,
                countryName: countryName,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoriteCountriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoriteCountriesTable,
      FavoriteCountry,
      $$FavoriteCountriesTableFilterComposer,
      $$FavoriteCountriesTableOrderingComposer,
      $$FavoriteCountriesTableAnnotationComposer,
      $$FavoriteCountriesTableCreateCompanionBuilder,
      $$FavoriteCountriesTableUpdateCompanionBuilder,
      (
        FavoriteCountry,
        BaseReferences<_$AppDatabase, $FavoriteCountriesTable, FavoriteCountry>,
      ),
      FavoriteCountry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FavoriteCountriesTableTableManager get favoriteCountries =>
      $$FavoriteCountriesTableTableManager(_db, _db.favoriteCountries);
}
