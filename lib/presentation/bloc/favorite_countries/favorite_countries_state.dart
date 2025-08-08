part of 'favorite_countries_bloc.dart';

class FavoriteCountriesState extends Equatable {
  final List<FavoriteCountry>? favoriteCountries;
  const FavoriteCountriesState({this.favoriteCountries});

  copyWith({List<FavoriteCountry>? favoriteCountries}) =>
      FavoriteCountriesState(
        favoriteCountries: favoriteCountries ?? this.favoriteCountries,
      );

  @override
  List<Object?> get props => [favoriteCountries];
}
