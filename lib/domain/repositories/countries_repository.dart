import 'package:prueba_homecenter/data/database/favorite_countries.dart';

abstract class CountriesRepository {
  Future<int> insert({String countryName});
  Future<List<FavoriteCountry>> getAll();
  Future<int> delete({String countryName});
}
