part of 'countries_bloc.dart';

class CountriesState {
  final List<CountriesResponse>? countries;
  final List<CountriesResponse>? country;
  const CountriesState({this.countries, this.country});

  copyWith({
    List<CountriesResponse>? countries,
    List<CountriesResponse>? country,
  }) => CountriesState(
    countries: countries ?? this.countries,
    country: country ?? this.country,
  );
}
