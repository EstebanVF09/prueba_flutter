import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prueba_homecenter/presentation/bloc/countries/countries_bloc.dart';
import 'package:prueba_homecenter/presentation/widgets/country_general_information.dart';
import 'package:prueba_homecenter/presentation/widgets/loader.dart';

class CountriesView extends StatelessWidget {
  const CountriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountriesBloc, CountriesState>(
      builder: (context, state) {
        return state.countries?.isEmpty ?? true
            ? showLoader()
            : ListView.builder(
                itemCount: state.countries?.length ?? 0,
                itemBuilder: (context, index) =>
                    CountryGeneralInformation(country: state.countries![index]),
              );
      },
    );
  }
}
