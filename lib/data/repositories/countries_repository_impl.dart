import 'package:prueba_homecenter/core/exceptions/server_exception.dart';
import 'package:prueba_homecenter/data/mappers/countries_mapper.dart';
import 'package:prueba_homecenter/data/models/countries_response.dart';
import 'package:prueba_homecenter/data/models/country_response.dart';
import 'package:prueba_homecenter/domain/repositories/countries_repository.dart';
import 'package:dio/dio.dart';

class CountriesRepositoryImpl implements CountriesRepository {
  final Dio dio;

  CountriesRepositoryImpl({required this.dio});

  @override
  Future<List<CountriesResponse>> getCountries() async {
    final response = await dio.get(
      "https://restcountries.com/v3.1/region/europe",
    );

    if (response.statusCode != 200) {
      throw ServerException(message: response.statusMessage);
    }

    final List<dynamic> data = response.data;

    final countries = data
        .map((countryJson) => CountriesMapper.fromJson(countryJson).toEntity())
        .toList();

    return countries;
  }

  @override
  Future<List<CountriesResponse>> getCountryByName(String name) async {
    final response = await dio.get(
      "https://restcountries.com/v3.1/translation/$name",
    );

    if (response.statusCode != 200) {
      throw ServerException(message: response.statusMessage);
    }

    final List<dynamic> data = response.data;

    final country = data
        .map((countryJson) => CountriesMapper.fromJson(countryJson).toEntity())
        .toList();

    return country;
  }
}
