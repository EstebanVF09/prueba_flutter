class CountryResponse {
  Name? name;
  List<String>? tld;
  String? cca2;
  String? ccn3;
  String? cioc;
  bool? independent;
  String? status;
  bool? unMember;
  Currencies? currencies;
  Idd? idd;
  List<String>? capital;
  List<String>? altSpellings;
  String? region;
  String? subregion;
  Languages? languages;
  List<int>? latlng;
  bool? landlocked;
  List<String>? borders;
  int? area;
  Demonyms? demonyms;
  String? cca3;
  Map<String, Translation>? translations;
  String? flag;
  Maps? maps;
  int? population;
  Gini? gini;
  String? fifa;
  Car? car;
  List<String>? timezones;
  List<String>? continents;
  Flags? flags;
  CoatOfArms? coatOfArms;
  String? startOfWeek;
  CapitalInfo? capitalInfo;
  PostalCode? postalCode;

  CountryResponse({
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
  });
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

class Currencies {
  Mdl? mdl;

  Currencies({this.mdl});
}

class Mdl {
  String? symbol;
  String? name;

  Mdl({this.symbol, this.name});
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

class Gini {
  double? the2018;

  Gini({this.the2018});
}

class Idd {
  String? root;
  List<String>? suffixes;

  Idd({this.root, this.suffixes});
}

class Languages {
  String? ron;

  Languages({this.ron});
}

class Maps {
  String? googleMaps;
  String? openStreetMaps;

  Maps({this.googleMaps, this.openStreetMaps});
}

class Name {
  String? common;
  String? official;
  NativeName? nativeName;

  Name({this.common, this.official, this.nativeName});
}

class NativeName {
  Translation? ron;

  NativeName({this.ron});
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
