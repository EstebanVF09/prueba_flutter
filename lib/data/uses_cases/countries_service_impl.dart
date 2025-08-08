import 'package:prueba_homecenter/data/models/countries_response.dart';
import 'package:prueba_homecenter/data/models/country_response.dart';
import 'package:prueba_homecenter/domain/repositories/countries_repository.dart';
import 'package:prueba_homecenter/domain/uses_cases/countries_service.dart';

class CountriesServiceImpl implements CountriesService {
  final CountriesRepository countriesRepository;

  CountriesServiceImpl({required this.countriesRepository});

  @override
  Future<List<CountriesResponse>> getCountries() async {
    var response = await countriesRepository.getCountries();
    return response;
  }

  @override
  Future<List<CountryResponse>> getCountryByName(String name) async {
    var response = await countriesRepository.getCountryByName(name);
    return response;
  }
}
