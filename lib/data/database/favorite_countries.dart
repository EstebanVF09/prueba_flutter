import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path_provider/path_provider.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;

part 'favorite_countries.g.dart';

class FavoriteCountries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get countryName => text().withLength(min: 1, max: 200)();
}

@DriftDatabase(tables: [FavoriteCountries])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  // Future<int> insertFavoriteCountry(FavoriteCountriesCompanion country) =>
  //     into(favoriteCountries).insert(country);

  // Future<List<FavoriteCountry>> getAllFavoriteCountries() =>
  //     select(favoriteCountries).get();

  // Future<int> deleteFavoriteCountry(int id) =>
  //     (delete(favoriteCountries)..where((c) => c.id.equals(id))).go();

  // Future<bool> isFavoriteCountry(String name) async {
  //   final query = select(favoriteCountries)
  //     ..where((c) => c.countryName.equals(name));
  //   final result = await query.get();
  //   return result.isNotEmpty;
  // }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final path = p.join(dir.path, 'favorite_countries.sqlite');
    return NativeDatabase(File(path), logStatements: true);
  });
}
