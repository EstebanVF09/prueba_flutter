import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prueba_homecenter/di/dependency_injection_configuration.dart';
import 'package:prueba_homecenter/domain/uses_cases/countries_service.dart';
import 'package:prueba_homecenter/domain/uses_cases/favorite_countries_service.dart';
import 'package:prueba_homecenter/presentation/bloc/countries/countries_bloc.dart';
import 'package:prueba_homecenter/presentation/bloc/favorite_countries/favorite_countries_bloc.dart';
import 'package:prueba_homecenter/presentation/views/countries_view.dart';

void main() async {
  dependencyInjectionConfiguration();
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travel App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Travel App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  void getCountriesEvent() {}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                CountriesBloc(countriesService: getIt<CountriesService>()),
          ),
          BlocProvider(
            create: (context) => FavoriteCountriesBloc(
              favoriteCountries: getIt<FavoriteCountriesService>(),
            ),
          ),
        ],
        child: CountriesView(),
      ),
    );
  }
}
