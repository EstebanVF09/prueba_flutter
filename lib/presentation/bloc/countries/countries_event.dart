part of 'countries_bloc.dart';

sealed class CountriesEvent {}

class GetCountries extends CountriesEvent {}

class GetCountryByName extends CountriesEvent {
  final String countryName;
  GetCountryByName({required this.countryName});
}

class RestoreSelectedCountry extends CountriesEvent {}
