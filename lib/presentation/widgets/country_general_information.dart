import 'package:flutter/material.dart';
import 'package:prueba_homecenter/data/models/countries_response.dart';
import 'package:prueba_homecenter/presentation/views/countries_details_view.dart';

class CountryGeneralInformation extends StatelessWidget {
  final CountriesResponse country;

  const CountryGeneralInformation({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                CountriesDetailsView(countryName: country.name!.official!),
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
                trailing: IconButton(
                  onPressed: () {},
                  icon: Icon(true ? Icons.favorite : Icons.favorite_border),
                ),
                title: Text(country.name?.official ?? ""),
                subtitle: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(text: "Capitales: "),
                      ...country.capital!.map(
                        (capital) => TextSpan(text: capital),
                      ),
                    ],
                  ),
                ),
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
