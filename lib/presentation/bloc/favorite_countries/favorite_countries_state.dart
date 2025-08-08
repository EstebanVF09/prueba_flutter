part of 'favorite_countries_bloc.dart';

class FavoriteCountriesState {
  final List<FavoriteCountry>? favoriteCountries;
  FavoriteCountriesState({this.favoriteCountries});

  copyWith({List<FavoriteCountry>? favoriteCountries}) =>
      FavoriteCountriesState(
        favoriteCountries: favoriteCountries ?? this.favoriteCountries,
      );
}
