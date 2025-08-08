import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prueba_homecenter/data/models/countries_response.dart';
import 'package:prueba_homecenter/presentation/bloc/countries/countries_bloc.dart';
import 'package:prueba_homecenter/presentation/bloc/favorite_countries/favorite_countries_bloc.dart';
import 'package:prueba_homecenter/presentation/views/countries_details_view.dart';

class CountryGeneralInformation extends StatelessWidget {
  final CountriesResponse country;

  const CountryGeneralInformation({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<CountriesBloc>().add(
          GetCountryByName(countryName: country.name!.common!),
        );
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                CountriesDetailsView(countryName: country.name!.common!),
          ),
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.only(left: 10, right: 10),
          child: Column(
            children: [
              ListTile(
                trailing: ValueListenableBuilder<bool>(
                  valueListenable: country.isFavoriteNotifier,
                  builder: (_, isFav, __) {
                    return IconButton(
                      onPressed: () {
                        country.isFavoriteNotifier.value = !isFav;
                        if (isFav) {
                          context.read<FavoriteCountriesBloc>().add(
                            DeleteFavoriteCountryByName(
                              countryName: country.name!.common!,
                            ),
                          );
                        } else {
                          context.read<FavoriteCountriesBloc>().add(
                            SaveFavoriteCountries(
                              countryName: country.name!.common!,
                            ),
                          );
                        }
                      },
                      icon: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : null,
                      ),
                    );
                  },
                ),
                title: Text(country.name?.official ?? ""),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  country.flag ?? "",
                  style: const TextStyle(fontSize: 80),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
