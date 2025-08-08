import 'package:flutter/material.dart';

class CountriesResponse {
  Name? name;
  List<String>? tld;
  String? cca2;
  String? ccn3;
  String? cioc;
  bool? independent;
  String? status;
  bool? unMember;
  Map<String, Currency>? currencies;
  Idd? idd;
  List<String>? capital;
  List<String>? altSpellings;
  String? region;
  String? subregion;
  Languages? languages;
  List<double>? latlng;
  bool? landlocked;
  List<String>? borders;
  double? area;
  Demonyms? demonyms;
  String? cca3;
  Map<String, Translation>? translations;
  String? flag;
  Maps? maps;
  int? population;
  Map<String, double>? gini;
  String? fifa;
  Car? car;
  List<String>? timezones;
  List<String>? continents;
  Flags? flags;
  CoatOfArms? coatOfArms;
  String? startOfWeek;
  CapitalInfo? capitalInfo;
  PostalCode? postalCode;
  bool isFavorite;
  ValueNotifier<bool> isFavoriteNotifier = ValueNotifier(false);
  CountriesResponse({
    this.name,
    this.tld,
    this.cca2,
    this.ccn3,
    this.cioc,
    this.independent,
    this.status,
    this.unMember,
    this.currencies,
    this.idd,
    this.capital,
    this.altSpellings,
    this.region,
    this.subregion,
    this.languages,
    this.latlng,
    this.landlocked,
    this.borders,
    this.area,
    this.demonyms,
    this.cca3,
    this.translations,
    this.flag,
    this.maps,
    this.population,
    this.gini,
    this.fifa,
    this.car,
    this.timezones,
    this.continents,
    this.flags,
    this.coatOfArms,
    this.startOfWeek,
    this.capitalInfo,
    this.postalCode,
    this.isFavorite = false,
    bool isFavoriteNotifier = false,
  }) : isFavoriteNotifier = ValueNotifier(isFavoriteNotifier);
}

class CapitalInfo {
  List<double>? latlng;

  CapitalInfo({this.latlng});
}

class Car {
  List<String>? signs;
  String? side;

  Car({this.signs, this.side});
}

class CoatOfArms {
  String? png;
  String? svg;

  CoatOfArms({this.png, this.svg});
}

class Currency {
  String? symbol;
  String? name;

  Currency({this.symbol, this.name});
}

class Demonyms {
  Eng? eng;
  Eng? fra;

  Demonyms({this.eng, this.fra});
}

class Eng {
  String? f;
  String? m;

  Eng({this.f, this.m});
}

class Flags {
  String? png;
  String? svg;
  String? alt;

  Flags({this.png, this.svg, this.alt});
}

class Idd {
  String? root;
  List<String>? suffixes;

  Idd({this.root, this.suffixes});
}

class Languages {
  String? ron;
  String? swe;
  String? est;
  String? por;
  String? slv;
  String? fra;
  String? dan;
  String? ukr;
  String? deu;
  String? lit;
  String? cnr;
  String? cat;
  String? ita;
  String? gsw;
  String? roh;
  String? fao;
  String? ell;
  String? rus;
  String? sqi;
  String? srp;
  String? hrv;
  String? ces;
  String? slk;
  String? fin;
  String? ltz;
  String? eng;
  String? nrf;
  String? isl;
  String? mkd;
  String? nor;
  String? nld;
  String? bel;
  String? mlt;
  String? nfr;
  String? gle;
  String? lat;
  String? spa;
  String? eus;
  String? glc;
  String? bul;
  String? pol;
  String? hun;
  String? glv;
  String? lav;
  String? nno;
  String? nob;
  String? smi;
  String? tur;
  String? bos;

  Languages({
    this.ron,
    this.swe,
    this.est,
    this.por,
    this.slv,
    this.fra,
    this.dan,
    this.ukr,
    this.deu,
    this.lit,
    this.cnr,
    this.cat,
    this.ita,
    this.gsw,
    this.roh,
    this.fao,
    this.ell,
    this.rus,
    this.sqi,
    this.srp,
    this.hrv,
    this.ces,
    this.slk,
    this.fin,
    this.ltz,
    this.eng,
    this.nrf,
    this.isl,
    this.mkd,
    this.nor,
    this.nld,
    this.bel,
    this.mlt,
    this.nfr,
    this.gle,
    this.lat,
    this.spa,
    this.eus,
    this.glc,
    this.bul,
    this.pol,
    this.hun,
    this.glv,
    this.lav,
    this.nno,
    this.nob,
    this.smi,
    this.tur,
    this.bos,
  });

  Map<String, dynamic> toJson() => {
    'ron': ron,
    'swe': swe,
    'est': est,
    'por': por,
    'slv': slv,
    'fra': fra,
    'dan': dan,
    'ukr': ukr,
    'deu': deu,
    'lit': lit,
    'cnr': cnr,
    'cat': cat,
    'ita': ita,
    'gsw': gsw,
    'roh': roh,
    'fao': fao,
    'ell': ell,
    'rus': rus,
    'sqi': sqi,
    'srp': srp,
    'hrv': hrv,
    'ces': ces,
    'slk': slk,
    'fin': fin,
    'ltz': ltz,
    'eng': eng,
    'nrf': nrf,
    'isl': isl,
    'mkd': mkd,
    'nor': nor,
    'nld': nld,
    'bel': bel,
    'mlt': mlt,
    'nfr': nfr,
    'gle': gle,
    'lat': lat,
    'spa': spa,
    'eus': eus,
    'glc': glc,
    'bul': bul,
    'pol': pol,
    'hun': hun,
    'glv': glv,
    'lav': lav,
    'nno': nno,
    'nob': nob,
    'smi': smi,
    'tur': tur,
    'bos': bos,
  };
}

class Maps {
  String? googleMaps;
  String? openStreetMaps;

  Maps({this.googleMaps, this.openStreetMaps});
}

class Name {
  String? common;
  String? official;
  Map<String, Translation>? nativeName;

  Name({this.common, this.official, this.nativeName});
}

class Translation {
  String? official;
  String? common;

  Translation({this.official, this.common});
}

class PostalCode {
  String? format;
  String? regex;

  PostalCode({this.format, this.regex});
}
