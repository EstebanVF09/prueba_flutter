import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:prueba_homecenter/data/repositories/countries_repository_impl.dart';
import 'package:prueba_homecenter/data/uses_cases/countries_service_impl.dart';
import 'package:prueba_homecenter/domain/repositories/countries_repository.dart';
import 'package:prueba_homecenter/domain/uses_cases/countries_service.dart';

final getIt = GetIt.I;

void dependencyInjectionConfiguration() {
  //Utils
  //Data
  getIt.registerLazySingleton<CountriesRepository>(
    () => CountriesRepositoryImpl(dio: Dio()),
  );
  //Uses case
  getIt.registerLazySingleton<CountriesService>(
    () =>
        CountriesServiceImpl(countriesRepository: getIt<CountriesRepository>()),
  );
  //Blocs
}
