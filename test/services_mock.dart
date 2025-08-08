import 'package:mockito/annotations.dart';
import 'package:prueba_homecenter/domain/uses_cases/countries_service.dart';
import 'package:prueba_homecenter/domain/uses_cases/favorite_countries_service.dart';

@GenerateNiceMocks([MockSpec<CountriesService>()])
@GenerateNiceMocks([MockSpec<FavoriteCountriesService>()])
void main() {}
