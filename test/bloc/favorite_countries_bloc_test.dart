import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:prueba_homecenter/data/database/favorite_countries.dart';
import 'package:prueba_homecenter/presentation/bloc/favorite_countries/favorite_countries_bloc.dart';

import '../services_mock.mocks.dart';

void main() {
  late FavoriteCountriesBloc favoriteBloc;
  late MockFavoriteCountriesService mockFavoriteService;

  final mockFavoriteList = [
    FavoriteCountry(id: 1, countryName: 'Colombia'),
    FavoriteCountry(id: 2, countryName: 'Peru'),
  ];

  setUp(() {
    mockFavoriteService = MockFavoriteCountriesService();
    favoriteBloc = FavoriteCountriesBloc(
      favoriteCountries: mockFavoriteService,
    );
  });

  tearDown(() {
    favoriteBloc.close();
  });

  blocTest<FavoriteCountriesBloc, FavoriteCountriesState>(
    'emite estado con lista de favoritos cuando getAll tiene éxito',
    build: () {
      when(
        mockFavoriteService.getAll(),
      ).thenAnswer((_) async => mockFavoriteList);
      return favoriteBloc;
    },
    act: (bloc) => bloc.add(GetFavoriteCountries()),
    expect: () => [FavoriteCountriesState(favoriteCountries: mockFavoriteList)],
    verify: (_) {
      verify(mockFavoriteService.getAll()).called(1);
    },
  );

  blocTest<FavoriteCountriesBloc, FavoriteCountriesState>(
    'emite estado actualizado tras eliminar un país favorito con éxito',
    build: () {
      when(
        mockFavoriteService.deleteByName(countryName: 'Colombia'),
      ).thenAnswer((_) async => 1);
      when(
        mockFavoriteService.getAll(),
      ).thenAnswer((_) async => mockFavoriteList);
      return favoriteBloc;
    },
    act: (bloc) =>
        bloc.add(DeleteFavoriteCountryByName(countryName: 'Colombia')),
    expect: () => [FavoriteCountriesState(favoriteCountries: mockFavoriteList)],
    verify: (_) {
      verify(
        mockFavoriteService.deleteByName(countryName: 'Colombia'),
      ).called(1);
      verify(mockFavoriteService.getAll()).called(1);
    },
  );

  blocTest<FavoriteCountriesBloc, FavoriteCountriesState>(
    'llama a insert cuando se guarda un país favorito',
    build: () {
      when(
        mockFavoriteService.insert(countryName: 'Argentina'),
      ).thenAnswer((_) async => Future.value(1));
      return favoriteBloc;
    },
    act: (bloc) => bloc.add(SaveFavoriteCountries(countryName: 'Argentina')),
    expect: () => [],
    verify: (_) {
      verify(mockFavoriteService.insert(countryName: 'Argentina')).called(1);
    },
  );
}
