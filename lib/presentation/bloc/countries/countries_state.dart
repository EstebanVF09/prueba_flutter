part of 'countries_bloc.dart';

class CountriesState {
  final List<CountriesResponse>? countries;
  const CountriesState({this.countries});

  copyWith(List<CountriesResponse>? countries) =>
      CountriesState(countries: countries ?? this.countries);
}
