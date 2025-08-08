import 'package:prueba_homecenter/data/models/countries_response.dart';

class CountriesMapper {
  NameMapper? name;
  List<String>? tld;
  String? cca2;
  String? ccn3;
  String? cioc;
  bool? independent;
  String? status;
  bool? unMember;
  CurrenciesMapper? currencies;
  IddMapper? idd;
  List<String>? capital;
  List<String>? altSpellings;
  String? region;
  String? subregion;
  LanguagesMapper? languages;
  List<double>? latlng;
  bool? landlocked;
  List<String>? borders;
  double? area;
  DemonymsMapper? demonyms;
  String? cca3;
  Map<String, TranslationMapper>? translations;
  String? flag;
  MapsMapper? maps;
  int? population;
  Map<String, double>? gini;
  String? fifa;
  CarMapper? car;
  List<String>? timezones;
  List<String>? continents;
  FlagsMapper? flags;
  CoatOfArmsMapper? coatOfArms;
  String? startOfWeek;
  CapitalInfoMapper? capitalInfo;
  PostalCodeMapper? postalCode;

  CountriesMapper({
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

  factory CountriesMapper.fromJson(
    Map<String, dynamic> json,
  ) => CountriesMapper(
    name: json["name"] == null ? null : NameMapper.fromJson(json["name"]),
    tld: json["tld"] == null
        ? []
        : List<String>.from(json["tld"]!.map((x) => x)),
    cca2: json["cca2"],
    ccn3: json["ccn3"],
    cioc: json["cioc"],
    independent: json["independent"],
    status: json["status"],
    unMember: json["unMember"],
    currencies: json["currencies"] == null
        ? null
        : CurrenciesMapper.fromJson(json["currencies"]),
    idd: json["idd"] == null ? null : IddMapper.fromJson(json["idd"]),
    capital: json["capital"] == null
        ? []
        : List<String>.from(json["capital"]!.map((x) => x)),
    altSpellings: json["altSpellings"] == null
        ? []
        : List<String>.from(json["altSpellings"]!.map((x) => x)),
    region: json["region"],
    subregion: json["subregion"],
    languages: json["languages"] == null
        ? null
        : LanguagesMapper.fromJson(json["languages"]),
    latlng: json["latlng"] == null
        ? []
        : List<double>.from(json["latlng"]!.map((x) => x)),
    landlocked: json["landlocked"],
    borders: json["borders"] == null
        ? []
        : List<String>.from(json["borders"]!.map((x) => x)),
    area: json["area"],
    demonyms: json["demonyms"] == null
        ? null
        : DemonymsMapper.fromJson(json["demonyms"]),
    cca3: json["cca3"],
    translations: Map.from(json["translations"]!).map(
      (k, v) =>
          MapEntry<String, TranslationMapper>(k, TranslationMapper.fromJson(v)),
    ),
    flag: json["flag"],
    maps: json["maps"] == null ? null : MapsMapper.fromJson(json["maps"]),
    population: json["population"],
    gini: json["gini"] == null
        ? null
        : Map<String, double>.from(
            json["gini"].map((k, v) => MapEntry(k, (v as num).toDouble())),
          ),
    fifa: json["fifa"],
    car: json["car"] == null ? null : CarMapper.fromJson(json["car"]),
    timezones: json["timezones"] == null
        ? []
        : List<String>.from(json["timezones"]!.map((x) => x)),
    continents: json["continents"] == null
        ? []
        : List<String>.from(json["continents"]!.map((x) => x)),
    flags: json["flags"] == null ? null : FlagsMapper.fromJson(json["flags"]),
    coatOfArms: json["coatOfArms"] == null
        ? null
        : CoatOfArmsMapper.fromJson(json["coatOfArms"]),
    startOfWeek: json["startOfWeek"],
    capitalInfo: json["capitalInfo"] == null
        ? null
        : CapitalInfoMapper.fromJson(json["capitalInfo"]),
    postalCode: json["postalCode"] == null
        ? null
        : PostalCodeMapper.fromJson(json["postalCode"]),
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "tld": tld == null ? [] : List<dynamic>.from(tld!.map((x) => x)),
    "cca2": cca2,
    "ccn3": ccn3,
    "cioc": cioc,
    "independent": independent,
    "status": status,
    "unMember": unMember,
    "currencies": currencies?.toJson(),
    "idd": idd,
    "capital": capital == null
        ? []
        : List<dynamic>.from(capital!.map((x) => x)),
    "altSpellings": altSpellings == null
        ? []
        : List<dynamic>.from(altSpellings!.map((x) => x)),
    "region": region,
    "subregion": subregion,
    "languages": languages,
    "latlng": latlng == null ? [] : List<dynamic>.from(latlng!.map((x) => x)),
    "landlocked": landlocked,
    "borders": borders == null
        ? []
        : List<dynamic>.from(borders!.map((x) => x)),
    "area": area,
    "demonyms": demonyms,
    "cca3": cca3,
    "translations": Map.from(
      translations!,
    ).map((k, v) => MapEntry<String, dynamic>(k, v)),
    "flag": flag,
    "maps": maps,
    "population": population,
    "gini": gini,
    "fifa": fifa,
    "car": car,
    "timezones": timezones == null
        ? []
        : List<dynamic>.from(timezones!.map((x) => x)),
    "continents": continents == null
        ? []
        : List<dynamic>.from(continents!.map((x) => x)),
    "flags": flags,
    "coatOfArms": coatOfArms,
    "startOfWeek": startOfWeek,
    "capitalInfo": capitalInfo,
    "postalCode": postalCode,
  };

  CountriesResponse toEntity() => CountriesResponse(
    name: name?.toEntity(),
    tld: tld,
    cca2: cca2,
    ccn3: ccn3,
    cioc: cioc,
    independent: independent,
    status: status,
    unMember: unMember,
    currencies: currencies?.toEntity(),
    idd: idd?.toEntity(),
    capital: capital,
    altSpellings: altSpellings,
    region: region,
    subregion: subregion,
    languages: languages?.toEntity(),
    latlng: latlng,
    landlocked: landlocked,
    borders: borders,
    area: area,
    demonyms: demonyms?.toEntity(),
    cca3: cca3,
    translations: translations?.map(
      (key, value) => MapEntry(key, value.toEntity()),
    ),
    flag: flag,
    maps: maps?.toEntity(),
    population: population,
    gini: gini,
    fifa: fifa,
    car: car?.toEntity(),
    timezones: timezones,
    continents: continents,
    flags: flags?.toEntity(),
    coatOfArms: coatOfArms?.toEntity(),
    startOfWeek: startOfWeek,
    capitalInfo: capitalInfo?.toEntity(),
    postalCode: postalCode?.toEntity(),
  );
}

class CapitalInfoMapper {
  List<double>? latlng;

  CapitalInfoMapper({this.latlng});

  factory CapitalInfoMapper.fromJson(Map<String, dynamic> json) =>
      CapitalInfoMapper(
        latlng: json["latlng"] == null
            ? []
            : List<double>.from(json["latlng"]!.map((x) => x?.toDouble())),
      );

  Map<String, dynamic> toJson() => {
    "latlng": latlng == null ? [] : List<dynamic>.from(latlng!.map((x) => x)),
  };

  CapitalInfo toEntity() => CapitalInfo(latlng: latlng);
}

class CarMapper {
  List<String>? signs;
  String? side;

  CarMapper({this.signs, this.side});

  factory CarMapper.fromJson(Map<String, dynamic> json) => CarMapper(
    signs: json["signs"] == null
        ? []
        : List<String>.from(json["signs"]!.map((x) => x)),
    side: json["side"],
  );

  Map<String, dynamic> toJson() => {
    "signs": signs == null ? [] : List<dynamic>.from(signs!.map((x) => x)),
    "side": side,
  };

  Car toEntity() => Car(side: side, signs: signs);
}

class CoatOfArmsMapper {
  String? png;
  String? svg;

  CoatOfArmsMapper({this.png, this.svg});

  factory CoatOfArmsMapper.fromJson(Map<String, dynamic> json) =>
      CoatOfArmsMapper(png: json["png"], svg: json["svg"]);

  Map<String, dynamic> toJson() => {"png": png, "svg": svg};

  CoatOfArms toEntity() => CoatOfArms(png: png, svg: svg);
}

class CurrenciesMapper {
  final Map<String, CurrencyMapper>? values;

  CurrenciesMapper({this.values});

  factory CurrenciesMapper.fromJson(Map<String, dynamic> json) {
    return CurrenciesMapper(
      values: json.map(
        (key, value) => MapEntry(key, CurrencyMapper.fromJson(value)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return values?.map((key, value) => MapEntry(key, value.toJson())) ?? {};
  }

  Map<String, Currency>? toEntity() {
    return values?.map((key, value) => MapEntry(key, value.toEntity()));
  }
}

class CurrencyMapper {
  String? name;
  String? symbol;

  CurrencyMapper({this.name, this.symbol});

  factory CurrencyMapper.fromJson(Map<String, dynamic> json) {
    return CurrencyMapper(name: json['name'], symbol: json['symbol']);
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'symbol': symbol};
  }

  Currency toEntity() => Currency(name: name, symbol: symbol);
}

class DemonymsMapper {
  EngMapper? eng;
  EngMapper? fra;

  DemonymsMapper({this.eng, this.fra});

  factory DemonymsMapper.fromJson(Map<String, dynamic> json) => DemonymsMapper(
    eng: json["eng"] == null ? null : EngMapper.fromJson(json["eng"]),
    fra: json["fra"] == null ? null : EngMapper.fromJson(json["fra"]),
  );

  Map<String, dynamic> toJson() => {"eng": eng?.toJson(), "fra": fra?.toJson()};

  Demonyms toEntity() => Demonyms(eng: eng?.toEntity(), fra: fra?.toEntity());
}

class EngMapper {
  String? f;
  String? m;

  EngMapper({this.f, this.m});

  factory EngMapper.fromJson(Map<String, dynamic> json) =>
      EngMapper(f: json["f"], m: json["m"]);

  Map<String, dynamic> toJson() => {"f": f, "m": m};

  Eng toEntity() => Eng(f: f, m: m);
}

class FlagsMapper {
  String? png;
  String? svg;
  String? alt;

  FlagsMapper({this.png, this.svg, this.alt});

  factory FlagsMapper.fromJson(Map<String, dynamic> json) =>
      FlagsMapper(png: json["png"], svg: json["svg"], alt: json["alt"]);

  Map<String, dynamic> toJson() => {"png": png, "svg": svg, "alt": alt};

  Flags toEntity() => Flags(png: png, svg: svg, alt: alt);
}

class GiniMapper {
  double? the2018;

  GiniMapper({this.the2018});

  factory GiniMapper.fromJson(Map<String, dynamic> json) =>
      GiniMapper(the2018: json["2018"]?.toDouble());

  Map<String, dynamic> toJson() => {"2018": the2018};
}

class IddMapper {
  String? root;
  List<String>? suffixes;

  IddMapper({this.root, this.suffixes});

  factory IddMapper.fromJson(Map<String, dynamic> json) => IddMapper(
    root: json["root"],
    suffixes: json["suffixes"] == null
        ? []
        : List<String>.from(json["suffixes"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "root": root,
    "suffixes": suffixes == null
        ? []
        : List<dynamic>.from(suffixes!.map((x) => x)),
  };

  Idd toEntity() => Idd(root: root, suffixes: suffixes);
}

class LanguagesMapper {
  String? ron;

  LanguagesMapper({this.ron});

  factory LanguagesMapper.fromJson(Map<String, dynamic> json) =>
      LanguagesMapper(ron: json["ron"]);

  Map<String, dynamic> toJson() => {"ron": ron};

  Languages toEntity() => Languages(ron: ron);
}

class MapsMapper {
  String? googleMaps;
  String? openStreetMaps;

  MapsMapper({this.googleMaps, this.openStreetMaps});

  factory MapsMapper.fromJson(Map<String, dynamic> json) => MapsMapper(
    googleMaps: json["googleMaps"],
    openStreetMaps: json["openStreetMaps"],
  );

  Map<String, dynamic> toJson() => {
    "googleMaps": googleMaps,
    "openStreetMaps": openStreetMaps,
  };

  Maps toEntity() =>
      Maps(googleMaps: googleMaps, openStreetMaps: openStreetMaps);
}

class NameMapper {
  String? common;
  String? official;
  Map<String, TranslationMapper>? nativeName;

  NameMapper({this.common, this.official, this.nativeName});

  factory NameMapper.fromJson(Map<String, dynamic> json) {
    return NameMapper(
      common: json["common"],
      official: json["official"],
      nativeName: json["nativeName"] == null
          ? null
          : Map<String, TranslationMapper>.from(
              json["nativeName"].map(
                (key, value) =>
                    MapEntry(key, TranslationMapper.fromJson(value)),
              ),
            ),
    );
  }

  Map<String, dynamic> toJson() => {
    "common": common,
    "official": official,
    "nativeName": nativeName?.map((k, v) => MapEntry(k, v.toJson())),
  };

  Name toEntity() => Name(
    common: common,
    official: official,
    nativeName: nativeName?.map((k, v) => MapEntry(k, v.toEntity())),
  );
}

class NativeNameMapper {
  TranslationMapper? ron;

  NativeNameMapper({this.ron});

  factory NativeNameMapper.fromJson(Map<String, dynamic> json) =>
      NativeNameMapper(
        ron: json["ron"] == null
            ? null
            : TranslationMapper.fromJson(json["ron"]),
      );

  Map<String, dynamic> toJson() => {"ron": ron?.toJson()};
}

class TranslationMapper {
  String? official;
  String? common;

  TranslationMapper({this.official, this.common});

  factory TranslationMapper.fromJson(Map<String, dynamic> json) =>
      TranslationMapper(official: json["official"], common: json["common"]);

  Map<String, dynamic> toJson() => {"official": official, "common": common};

  Translation toEntity() => Translation(official: official, common: common);
}

class PostalCodeMapper {
  String? format;
  String? regex;

  PostalCodeMapper({this.format, this.regex});

  factory PostalCodeMapper.fromJson(Map<String, dynamic> json) =>
      PostalCodeMapper(format: json["format"], regex: json["regex"]);

  Map<String, dynamic> toJson() => {"format": format, "regex": regex};

  PostalCode toEntity() => PostalCode(format: format, regex: regex);
}
