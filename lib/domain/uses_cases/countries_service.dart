import 'package:prueba_homecenter/data/models/countries_response.dart';

abstract class CountriesService {
  Future<List<CountriesResponse>> getCountries();
  Future<List<CountriesResponse>> getCountryByName(String name);
}
