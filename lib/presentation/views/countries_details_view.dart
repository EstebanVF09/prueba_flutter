import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prueba_homecenter/presentation/bloc/countries/countries_bloc.dart';

class CountriesDetailsView extends StatelessWidget {
  final String countryName;
  const CountriesDetailsView({super.key, required this.countryName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(countryName)),
      body: BlocBuilder<CountriesBloc, CountriesState>(
        builder: (context, state) {
          final country = state.country?.firstOrNull;
          return Center(child: Text(country?.name?.official ?? "Cargando"));
        },
      ),
    );
  }
}
