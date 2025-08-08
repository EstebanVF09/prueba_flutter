import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:prueba_homecenter/core/dio/dio_impl.dart';
import 'package:prueba_homecenter/data/database/favorite_countries.dart';
import 'package:prueba_homecenter/data/repositories/countries_repository_impl.dart';
import 'package:prueba_homecenter/data/repositories/favorite_countries_repository_impl.dart';
import 'package:prueba_homecenter/data/uses_cases/countries_service_impl.dart';
import 'package:prueba_homecenter/data/uses_cases/favorite_countries_service_impl.dart';
import 'package:prueba_homecenter/domain/repositories/countries_repository.dart';
import 'package:prueba_homecenter/domain/repositories/favorite_countries_repository.dart';
import 'package:prueba_homecenter/domain/uses_cases/countries_service.dart';
import 'package:prueba_homecenter/domain/uses_cases/favorite_countries_service.dart';

final getIt = GetIt.I;

Future<void> dependencyInjectionConfiguration() async {
  //Utils
  getIt.registerLazySingleton<DioImpl>(() => DioImpl());
  //Data
  getIt.registerLazySingleton<CountriesRepository>(
    () => CountriesRepositoryImpl(dioImpl: getIt<DioImpl>()),
  );
  getIt.registerLazySingleton<FavoriteCountriesRepository>(
    () => FavoriteCountriesRepositoryImpl(database: AppDatabase()),
  );
  //Uses case
  getIt.registerLazySingleton<CountriesService>(
    () => CountriesServiceImpl(
      countriesRepository: getIt<CountriesRepository>(),
      favoriteCountriesRepository: getIt<FavoriteCountriesRepository>(),
    ),
  );
  getIt.registerLazySingleton<FavoriteCountriesService>(
    () => FavoriteCountriesServiceImpl(
      favoriteCountriesRepository: getIt<FavoriteCountriesRepository>(),
    ),
  );
}
