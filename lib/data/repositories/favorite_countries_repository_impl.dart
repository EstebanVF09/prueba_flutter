import 'package:prueba_homecenter/data/database/favorite_countries.dart';
import 'package:prueba_homecenter/domain/repositories/favorite_countries_repository.dart';

class FavoriteCountriesRepositoryImpl implements FavoriteCountriesRepository {
  final AppDatabase database;

  FavoriteCountriesRepositoryImpl({required this.database});

  @override
  Future<int> delete({required int id}) async {
    final result = await (database.delete(
      database.favoriteCountries,
    )..where((c) => c.id.equals(id))).go();
    return result;
  }

  @override
  Future<List<FavoriteCountry>> getAll() async {
    List<FavoriteCountry> result = await database
        .select(database.favoriteCountries)
        .get();
    return result;
  }

  @override
  Future<int> insert({required String countryName}) async {
    final result = await database
        .into(database.favoriteCountries)
        .insert(FavoriteCountriesCompanion.insert(countryName: countryName));
    return result;
  }

  @override
  Future<FavoriteCountry?> getById({required int id}) async {
    final result = await (database.select(
      database.favoriteCountries,
    )..where((c) => c.id.equals(id))).getSingleOrNull();
    return result;
  }

  @override
  Future<FavoriteCountry?> getByName({required String countryName}) async {
    final result = await (database.select(
      database.favoriteCountries,
    )..where((c) => c.countryName.equals(countryName))).get();
    return result.isNotEmpty ? result.first : null;
  }
}
