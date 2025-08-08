import 'package:prueba_homecenter/data/models/countries_response.dart';

abstract class CountriesRepository {
  Future<List<CountriesResponse>> getCountries();
  Future<List<CountriesResponse>> getCountryByName(String name);
}
