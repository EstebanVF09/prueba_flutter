import 'package:prueba_homecenter/data/models/countries_response.dart';

extension CountriesResponseTestFactory on CountriesResponse {
  static CountriesResponse test({
    String? commonName,
    List<String>? capital,
    bool? isFavorite,
  }) {
    return CountriesResponse(
      name: Name(common: commonName ?? 'España'),
      capital: capital ?? ['Madrid'],
      isFavorite: isFavorite ?? false,
    );
  }
}
