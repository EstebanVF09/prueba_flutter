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
          return Center(
            child: Text(state.country?.name?.official ?? "Cargando"),
          );
        },
      ),
    );
  }
}
