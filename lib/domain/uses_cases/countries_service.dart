import 'package:prueba_homecenter/data/models/countries_response.dart';
import 'package:prueba_homecenter/data/models/country_response.dart';

abstract class CountriesService {
  Future<List<CountriesResponse>> getCountries();
  Future<List<CountryResponse>> getCountryByName(String name);
}
