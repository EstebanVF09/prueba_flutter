part of 'favorite_countries_bloc.dart';

sealed class FavoriteCountriesEvent {}

class GetFavoriteCountries extends FavoriteCountriesEvent {}

class DeleteFavoriteCountry extends FavoriteCountriesEvent {
  final int id;
  DeleteFavoriteCountry({required this.id});
}

class DeleteFavoriteCountryByName extends FavoriteCountriesEvent {
  final String countryName;
  DeleteFavoriteCountryByName({required this.countryName});
}

class SaveFavoriteCountries extends FavoriteCountriesEvent {
  final String countryName;
  SaveFavoriteCountries({required this.countryName});
}
