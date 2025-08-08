import 'package:flutter/material.dart';

class CountriesDetailsView extends StatelessWidget {
  final String countryName;
  const CountriesDetailsView({super.key, required this.countryName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Country Details')),
      body: const Center(child: Text('Detalles del país aquí')),
    );
  }
}
