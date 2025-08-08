import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prueba_homecenter/presentation/bloc/countries/countries_bloc.dart';
import 'package:prueba_homecenter/presentation/bloc/favorite_countries/favorite_countries_bloc.dart';
import 'package:prueba_homecenter/presentation/views/countries_details_view.dart';

class FavoriteCountriesView extends StatelessWidget {
  const FavoriteCountriesView({super.key});

  void deleteFavorite(
    BuildContext context,
    FavoriteCountriesState state,
    int index,
  ) {
    final countryName = state.favoriteCountries?[index].countryName;

    context.read<FavoriteCountriesBloc>().add(
      DeleteFavoriteCountryByName(countryName: countryName!),
    );
    final countriesState = context.read<CountriesBloc>().state;
    final country = countriesState.countries
        ?.where((c) => c.name?.common == countryName)
        .singleOrNull;
    country?.isFavoriteNotifier.value = false;
  }

  @override
  Widget build(BuildContext context) {
    context.read<FavoriteCountriesBloc>().add(GetFavoriteCountries());
    return BlocBuilder<FavoriteCountriesBloc, FavoriteCountriesState>(
      builder: (context, state) {
        return state.favoriteCountries?.isEmpty ?? true
            ? Center(child: Text("Sin datos"))
            : ListView.builder(
                itemCount: state.favoriteCountries?.length ?? 0,
                itemBuilder: (context, index) => ListTile(
                  title: Text(
                    state.favoriteCountries?[index].countryName ?? "",
                  ),
                  trailing: IconButton(
                    onPressed: () => deleteFavorite(context, state, index),
                    icon: Icon(Icons.delete_forever),
                  ),
                  onTap: () {
                    final countryName =
                        state.favoriteCountries?[index].countryName;
                    context.read<CountriesBloc>().add(
                      GetCountryByName(countryName: countryName!),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            CountriesDetailsView(countryName: countryName),
                      ),
                    );
                  },
                ),
              );
      },
    );
  }
}
