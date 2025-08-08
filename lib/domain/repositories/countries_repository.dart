import 'package:prueba_homecenter/data/models/countries_response.dart';
import 'package:prueba_homecenter/data/models/country_response.dart';

abstract class CountriesRepository {
  Future<List<CountriesResponse>> getCountries();
  Future<CountryResponse> getCountryByName(String name);
}
