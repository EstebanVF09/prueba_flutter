import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mockito/mockito.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dio/dio.dart';
import 'package:prueba_homecenter/domain/uses_cases/countries_service.dart';
import 'package:prueba_homecenter/presentation/bloc/countries/countries_bloc.dart';

import '../models_mock.dart';
import '../services_mock.mocks.dart';

void main() {
  final sl = GetIt.instance;

  late CountriesBloc countriesBloc;
  late MockCountriesService mockCountriesService;

  setUp(() {
    sl.reset();
    mockCountriesService = MockCountriesService();
    sl.registerLazySingleton<CountriesService>(() => mockCountriesService);
    countriesBloc = CountriesBloc(countriesService: mockCountriesService);
  });

  tearDown(() {
    countriesBloc.close();
  });

  final mockCountry = CountriesResponseTestFactory.test();

  final mockCountriesList = [mockCountry];

  blocTest<CountriesBloc, CountriesState>(
    'emite estado con lista de países cuando GetCountries tiene éxito',
    build: () {
      when(
        mockCountriesService.getCountries(),
      ).thenAnswer((_) async => mockCountriesList);
      return countriesBloc;
    },
    act: (bloc) => bloc.add(GetCountries()),
    expect: () => [CountriesState(countries: mockCountriesList)],
    verify: (_) {
      verify(mockCountriesService.getCountries());
    },
  );

  blocTest<CountriesBloc, CountriesState>(
    'no emite estado cuando GetCountries falla por conexión',
    build: () {
      when(mockCountriesService.getCountries()).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: ''),
          type: DioExceptionType.connectionError,
        ),
      );
      return countriesBloc;
    },
    act: (bloc) => bloc.add(GetCountries()),
    expect: () => [],
    verify: (_) {
      verify(mockCountriesService.getCountries());
    },
  );

  blocTest<CountriesBloc, CountriesState>(
    'emite estado con país cuando GetCountryByName tiene éxito',
    build: () {
      when(
        mockCountriesService.getCountryByName('Moldova'),
      ).thenAnswer((_) async => mockCountriesList);
      return countriesBloc;
    },
    act: (bloc) => bloc.add(GetCountryByName(countryName: 'Moldova')),
    expect: () => [CountriesState(countries: [], country: mockCountriesList)],
    verify: (_) {
      verify(mockCountriesService.getCountryByName("Moldova"));
    },
  );

  blocTest<CountriesBloc, CountriesState>(
    'no emite estado cuando GetCountryByName falla por conexión',
    build: () {
      when(mockCountriesService.getCountryByName(any)).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: ''),
          type: DioExceptionType.connectionError,
        ),
      );
      return countriesBloc;
    },
    act: (bloc) => bloc.add(GetCountryByName(countryName: 'Moldova')),
    expect: () => [],
    verify: (_) {
      verify(mockCountriesService.getCountryByName("Moldova"));
    },
  );
}
