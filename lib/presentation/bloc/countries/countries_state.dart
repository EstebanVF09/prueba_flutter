part of 'countries_bloc.dart';

class CountriesState extends Equatable {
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

  @override
  List<Object?> get props => [countries, country];
}
