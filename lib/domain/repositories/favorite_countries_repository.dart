import 'package:prueba_homecenter/data/database/favorite_countries.dart';

abstract class FavoriteCountriesRepository {
  Future<int> insert({required String countryName});
  Future<List<FavoriteCountry>> getAll();
  Future<int> delete({required int id});
  Future<FavoriteCountry?> getById({required int id});
  Future<FavoriteCountry?> getByName({required String countryName});
}
