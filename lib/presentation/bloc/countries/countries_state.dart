part of 'countries_bloc.dart';

class CountriesState {
  final List<CountriesResponse>? countries;
  final CountryResponse? country;
  const CountriesState({this.countries, this.country});

  copyWith({List<CountriesResponse>? countries, CountryResponse? country}) =>
      CountriesState(
        countries: countries ?? this.countries,
        country: country ?? this.country,
      );
}
