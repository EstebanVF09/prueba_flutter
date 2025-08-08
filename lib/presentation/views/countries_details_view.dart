import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prueba_homecenter/presentation/bloc/countries/countries_bloc.dart';
import 'package:prueba_homecenter/presentation/widgets/country_details.dart';
import 'package:prueba_homecenter/presentation/widgets/loader.dart';

class CountriesDetailsView extends StatelessWidget {
  final String? countryName;
  const CountriesDetailsView({super.key, required this.countryName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(countryName ?? "Cargando"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            context.read<CountriesBloc>().add(RestoreSelectedCountry());
            Navigator.of(context).pop();
          },
        ),
      ),
      body: BlocBuilder<CountriesBloc, CountriesState>(
        builder: (context, state) {
          final country = state.country?.firstOrNull;
          return state.country?.isEmpty ?? true
              ? showLoader()
              : CountryDetails(country: country!);
        },
      ),
    );
  }
}
