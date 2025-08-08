import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prueba_homecenter/data/database/favorite_countries.dart';
import 'package:prueba_homecenter/data/repositories/favorite_countries_repository_impl.dart';

void main() {
  late AppDatabase mockDatabase;
  late FavoriteCountriesRepositoryImpl repository;

  setUp(() {
    mockDatabase = AppDatabase.forTesting(NativeDatabase.memory());
    repository = FavoriteCountriesRepositoryImpl(database: mockDatabase);
  });

  tearDown(() async {
    await mockDatabase.close();
  });

  test('insertar país favorito y obtenerlo', () async {
    final id = await repository.insert(countryName: 'Colombia');

    expect(id, greaterThan(0));

    final country = await repository.getById(id: id);
    expect(country, isNotNull);
    expect(country!.countryName, 'Colombia');
  });

  test('obtener todos los países favoritos', () async {
    await repository.insert(countryName: 'Argentina');
    await repository.insert(countryName: 'Brasil');

    final allCountries = await repository.getAll();

    expect(allCountries.length, 2);
    expect(
      allCountries.map((c) => c.countryName),
      containsAll(['Argentina', 'Brasil']),
    );
  });
  test('borrar país favorito por id', () async {
    final id = await repository.insert(countryName: 'México');

    final deleteCount = await repository.delete(id: id);
    expect(deleteCount, 1);

    final country = await repository.getById(id: id);
    expect(country, isNull);
  });
  test('buscar país favorito por nombre', () async {
    await repository.insert(countryName: 'Perú');

    final country = await repository.getByName(countryName: 'Perú');
    expect(country, isNotNull);
    expect(country!.countryName, 'Perú');
  });

  test('buscar país favorito devuelve null si no existe', () async {
    final country = await repository.getByName(countryName: 'NoExiste');
    expect(country, isNull);
  });
}
