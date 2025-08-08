import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prueba_homecenter/data/models/countries_response.dart';
import 'package:prueba_homecenter/domain/uses_cases/countries_service.dart';

part 'countries_event.dart';
part 'countries_state.dart';

class CountriesBloc extends Bloc<CountriesEvent, CountriesState> {
  final CountriesService countriesService;

  CountriesBloc({required this.countriesService}) : super(CountriesState()) {
    on<GetCountries>(getCountries);
    on<GetCountryByName>(getCountryByName);
    on<RestoreSelectedCountry>(
      (event, emitter) => state.copyWith(country: null),
    );
    add(GetCountries());
  }

  void getCountries(GetCountries event, Emitter<CountriesState> emit) async {
    try {
      final response = await countriesService.getCountries();
      emit(state.copyWith(countries: response));
    } on DioException catch (ex) {
      if (ex.type == DioExceptionType.connectionError) {
        print("Sin Conexion a internet");
      } else {
        print(ex.message);
      }
    }
  }

  void getCountryByName(
    GetCountryByName event,
    Emitter<CountriesState> emit,
  ) async {
    try {
      final response = await countriesService.getCountryByName(
        event.countryName,
      );
      emit(state.copyWith(country: response));
    } on DioException catch (ex) {
      if (ex.type == DioExceptionType.connectionError) {
        print("Sin Conexion a internet");
      } else {
        print(ex.message);
      }
    }
  }
}
