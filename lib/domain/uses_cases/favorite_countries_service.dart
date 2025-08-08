import 'package:prueba_homecenter/data/database/favorite_countries.dart';

abstract class FavoriteCountriesService {
  Future<int> insert({required String countryName});
  Future<List<FavoriteCountry>> getAll();
  Future<int> delete({required int id});
  Future<int> deleteByName({required String countryName});
  Future<FavoriteCountry?> getById({required int id});
}
