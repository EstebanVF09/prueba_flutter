import 'package:prueba_homecenter/data/models/countries_response.dart';
import 'package:prueba_homecenter/data/models/country_response.dart';
import 'package:prueba_homecenter/domain/repositories/countries_repository.dart';
import 'package:prueba_homecenter/domain/repositories/favorite_countries_repository.dart';
import 'package:prueba_homecenter/domain/uses_cases/countries_service.dart';

class CountriesServiceImpl implements CountriesService {
  final CountriesRepository countriesRepository;
  final FavoriteCountriesRepository favoriteCountriesRepository;
  CountriesServiceImpl({
    required this.countriesRepository,
    required this.favoriteCountriesRepository,
  });

  @override
  Future<List<CountriesResponse>> getCountries() async {
    final response = await countriesRepository.getCountries();
    final favorites = await favoriteCountriesRepository.getAll();
    final favoriteNames = favorites.map((f) => f.countryName).toSet();

    for (var country in response) {
      country.isFavoriteNotifier.value = favoriteNames.contains(
        country.name?.official,
      );
    }
    return response;
  }

  @override
  Future<List<CountriesResponse>> getCountryByName(String name) async {
    final response = await countriesRepository.getCountryByName(name);
    return response;
  }
}
