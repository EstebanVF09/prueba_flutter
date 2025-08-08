import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prueba_homecenter/di/dependency_injection_configuration.dart';
import 'package:prueba_homecenter/domain/uses_cases/countries_service.dart';
import 'package:prueba_homecenter/domain/uses_cases/favorite_countries_service.dart';
import 'package:prueba_homecenter/presentation/bloc/countries/countries_bloc.dart';
import 'package:prueba_homecenter/presentation/bloc/favorite_countries/favorite_countries_bloc.dart';
import 'package:prueba_homecenter/presentation/views/countries_view.dart';
import 'package:prueba_homecenter/presentation/views/favorite_countries.view.dart';
import 'package:prueba_homecenter/presentation/widgets/navigation_bar.dart';

void main() async {
  dependencyInjectionConfiguration();
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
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
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Travel App',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey),
        ),
        home: const MyHomePage(title: 'Travel App'),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

final List<Widget> _pages = [CountriesView(), FavoriteCountriesView()];

class _MyHomePageState extends State<MyHomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBarApp(
        selectedIndex: _currentIndex,
        onPageSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
