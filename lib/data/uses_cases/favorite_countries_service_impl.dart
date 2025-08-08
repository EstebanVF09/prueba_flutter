import 'package:prueba_homecenter/data/database/favorite_countries.dart';
import 'package:prueba_homecenter/domain/repositories/favorite_countries_repository.dart';
import 'package:prueba_homecenter/domain/uses_cases/favorite_countries_service.dart';

class FavoriteCountriesServiceImpl implements FavoriteCountriesService {
  final FavoriteCountriesRepository favoriteCountriesRepository;

  FavoriteCountriesServiceImpl({required this.favoriteCountriesRepository});

  @override
  Future<int> delete({required int id}) async {
    final country = await getById(id: id);
    if (country == null) return 0;
    final result = await favoriteCountriesRepository.delete(id: id);
    return result;
  }

  @override
  Future<int> deleteByName({required String countryName}) async {
    final country = await favoriteCountriesRepository.getByName(
      countryName: countryName,
    );
    if (country == null) return 0;
    final result = await favoriteCountriesRepository.delete(id: country.id);
    return result;
  }

  @override
  Future<List<FavoriteCountry>> getAll() async {
    final result = await favoriteCountriesRepository.getAll();
    return result;
  }

  @override
  Future<FavoriteCountry?> getById({required int id}) async {
    final result = await favoriteCountriesRepository.getById(id: id);
    return result;
  }

  @override
  Future<int> insert({required String countryName}) async {
    final country = await favoriteCountriesRepository.getByName(
      countryName: countryName,
    );
    if (country != null) return 0;
    final result = await favoriteCountriesRepository.insert(
      countryName: countryName,
    );
    return result;
  }
}
