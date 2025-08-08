import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prueba_homecenter/data/models/countries_response.dart';
import 'package:prueba_homecenter/domain/uses_cases/countries_service.dart';

part 'countries_event.dart';
part 'countries_state.dart';

class CountriesBloc extends Bloc<CountriesEvent, CountriesState> {
  final CountriesService countriesService;

  CountriesBloc({required this.countriesService}) : super(CountriesState()) {
    on<CountriesEvent>((event, emit) {});
    on<GetCountries>(getCountries);
    add(GetCountries());
  }

  void getCountries(GetCountries event, Emitter<CountriesState> emit) async {
    try {
      final response = await countriesService.getCountries();
      emit(state.copyWith(response));
    } on DioException catch (ex) {
      if (ex.type == DioExceptionType.connectionError) {
        print("Sin Conexion a internet");
      } else {
        print(ex.message);
      }
    }
  }
}
