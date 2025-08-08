import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prueba_homecenter/data/database/favorite_countries.dart';
import 'package:prueba_homecenter/domain/uses_cases/favorite_countries_service.dart';

part 'favorite_countries_event.dart';
part 'favorite_countries_state.dart';

class FavoriteCountriesBloc
    extends Bloc<FavoriteCountriesEvent, FavoriteCountriesState> {
  final FavoriteCountriesService favoriteCountries;

  FavoriteCountriesBloc({required this.favoriteCountries})
    : super(FavoriteCountriesState()) {
    on<GetFavoriteCountries>(getFavoriteCountries);
    on<SaveFavoriteCountries>(saveFavoriteCountries);
    on<DeleteFavoriteCountryByName>(deleteFavoriteCountryByName);
  }
  void getFavoriteCountries(
    GetFavoriteCountries event,
    Emitter<FavoriteCountriesState> emit,
  ) async {
    try {
      final response = await favoriteCountries.getAll();
      emit(state.copyWith(favoriteCountries: response));
    } catch (ex) {}
  }

  void deleteFavoriteCountryByName(
    DeleteFavoriteCountryByName event,
    Emitter<FavoriteCountriesState> emit,
  ) async {
    try {
      final deleteResult = await favoriteCountries.deleteByName(
        countryName: event.countryName,
      );
      if (deleteResult != 0) {
        final getFavorites = await favoriteCountries.getAll();
        emit(state.copyWith(favoriteCountries: getFavorites));
      }
    } catch (ex) {
      print(ex);
    }
  }

  void saveFavoriteCountries(
    SaveFavoriteCountries event,
    Emitter<FavoriteCountriesState> emit,
  ) async {
    try {
      final response = await favoriteCountries.insert(
        countryName: event.countryName,
      );
      // emit(state.copyWith(response));
    } catch (ex) {}
  }
}
