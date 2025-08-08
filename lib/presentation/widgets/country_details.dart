import 'package:flutter/material.dart';
import 'package:prueba_homecenter/data/models/countries_response.dart';

class CountryDetails extends StatelessWidget {
  final CountriesResponse country;

  const CountryDetails({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(country.flag ?? "", style: const TextStyle(fontSize: 160)),
              const SizedBox(height: 24),

              const Text(
                "Capital:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
              ),
              ...country.capital!.map(
                (capital) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(capital, style: const TextStyle(fontSize: 20)),
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                "Área:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
              ),
              Text("${country.area}", style: const TextStyle(fontSize: 20)),
              const SizedBox(height: 16),

              const Text(
                "Lenguajes:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
              ),
              Text(
                (country.languages
                        ?.toJson()
                        .values
                        .where((v) => v != null)
                        .join(', ')) ??
                    '',
                style: const TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              const Text(
                "Moneda:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
              ),
              Text(
                (country.currencies ?? {}).values
                    .map((c) => c.name ?? '')
                    .where((name) => name.isNotEmpty)
                    .join(', '),
                style: const TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              const Text(
                "Continente:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
              ),
              Text(
                country.continents!
                    .map((c) => c)
                    .where((name) => name.isNotEmpty)
                    .join(', '),
                style: const TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
