import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

class TriviaData {
  TriviaData({
    required this.countriesByLetter,
    required this.placesByLetter,
    required this.thingsByLetter,
    required this.namesByLetter,
    required this.fruitsByLetter,
    required this.capitalsByLetter,
    required this.organsByLetter,
    required this.scienceTermsByLetter,
    required this.historicalFiguresByLetter,
    required this.geniusRiddles,
  });

  final Map<String, List<String>> countriesByLetter;
  final Map<String, List<String>> placesByLetter;
  final Map<String, List<String>> thingsByLetter;
  final Map<String, List<String>> namesByLetter;
  final Map<String, List<String>> fruitsByLetter;
  final Map<String, List<String>> capitalsByLetter;
  final Map<String, List<String>> organsByLetter;
  final Map<String, List<String>> scienceTermsByLetter;
  final Map<String, List<String>> historicalFiguresByLetter;
  final List<Riddle> geniusRiddles;

  static Future<TriviaData> loadFromAsset([
    String path = 'assets/data/trivia_data.json',
  ]) async {
    final jsonString = await rootBundle.loadString(path);
    final Map<String, dynamic> data =
        json.decode(jsonString) as Map<String, dynamic>;
    return TriviaData.fromJson(data);
  }

  factory TriviaData.fromJson(Map<String, dynamic> json) {
    Map<String, List<String>> parseMap(String key) {
      final raw = json[key] as Map<String, dynamic>? ?? const {};
      return raw.map(
        (k, value) => MapEntry(k, List<String>.from(value as List)),
      );
    }

    List<Riddle> parseRiddles() {
      final list = json['geniusRiddles'] as List<dynamic>? ?? const [];
      return list
          .map(
            (item) => Riddle.fromJson(item as Map<String, dynamic>),
          )
          .toList(growable: false);
    }

    return TriviaData(
      countriesByLetter: parseMap('countriesByLetter'),
      placesByLetter: parseMap('placesByLetter'),
      thingsByLetter: parseMap('thingsByLetter'),
      namesByLetter: parseMap('namesByLetter'),
      fruitsByLetter: parseMap('fruitsByLetter'),
      capitalsByLetter: parseMap('capitalsByLetter'),
      organsByLetter: parseMap('organsByLetter'),
      scienceTermsByLetter: parseMap('scienceTermsByLetter'),
      historicalFiguresByLetter: parseMap('historicalFiguresByLetter'),
      geniusRiddles: parseRiddles(),
    );
  }

  bool hasCountry(String letter) => _hasEntry(countriesByLetter, letter);

  bool hasCountryEndingWithSameLetter(String letter) {
    final upper = letter.toUpperCase();
    return countriesByLetter[upper]?.any((country) {
          final lastLetter = _lastAlphabeticLetter(country);
          return lastLetter != null && lastLetter == upper;
        }) ??
        false;
  }

  bool hasCountryEndingWithVowel(String letter) {
    const vowels = {'A', 'E', 'I', 'O', 'U', 'Y'};
    final upper = letter.toUpperCase();
    return countriesByLetter[upper]?.any((country) {
          final lastLetter = _lastAlphabeticLetter(country);
          return lastLetter != null && vowels.contains(lastLetter);
        }) ??
        false;
  }

  bool hasPlace(String letter) => _hasEntry(placesByLetter, letter);

  bool hasThing(String letter) => _hasEntry(thingsByLetter, letter);

  bool hasName(String letter) => _hasEntry(namesByLetter, letter);

  bool hasFruit(String letter) => _hasEntry(fruitsByLetter, letter);

  bool hasCapital(String letter) => _hasEntry(capitalsByLetter, letter);

  bool hasOrgan(String letter) => _hasEntry(organsByLetter, letter);

  bool hasScienceTerm(String letter) => _hasEntry(scienceTermsByLetter, letter);

  bool hasHistoricalFigure(String letter) =>
      _hasEntry(historicalFiguresByLetter, letter);

  bool isCountry(String letter, String answer) =>
      _matchesEntry(countriesByLetter, letter, answer);

  bool isCountryEndingWithSameLetter(String letter, String answer) {
    final entry = _findEntry(countriesByLetter, letter, answer);
    if (entry == null) {
      return false;
    }
    final lastLetter = _lastAlphabeticLetter(entry);
    return lastLetter != null && lastLetter == letter.toUpperCase();
  }

  bool isCountryEndingWithVowel(String letter, String answer) {
    const vowels = {'A', 'E', 'I', 'O', 'U', 'Y'};
    final entry = _findEntry(countriesByLetter, letter, answer);
    if (entry == null) {
      return false;
    }
    final lastLetter = _lastAlphabeticLetter(entry);
    return lastLetter != null && vowels.contains(lastLetter);
  }

  bool isPlace(String letter, String answer) =>
      _matchesEntry(placesByLetter, letter, answer) ||
      _matchesKeywordPlace(letter, answer);

  bool isThing(String letter, String answer) =>
      _matchesEntry(thingsByLetter, letter, answer);

  bool isName(String letter, String answer) =>
      _matchesEntry(namesByLetter, letter, answer);

  bool isFruit(String letter, String answer) =>
      _matchesEntry(fruitsByLetter, letter, answer);

  bool isCapital(String letter, String answer) =>
      _matchesEntry(capitalsByLetter, letter, answer);

  bool isOrgan(String letter, String answer) =>
      _matchesEntry(organsByLetter, letter, answer);

  bool isScienceTerm(String letter, String answer) =>
      _matchesEntry(scienceTermsByLetter, letter, answer);

  bool isHistoricalFigure(String letter, String answer) =>
      _matchesEntry(historicalFiguresByLetter, letter, answer);

  bool matchesNormalized(String a, String b) => _normalize(a) == _normalize(b);

  static bool _hasEntry(Map<String, List<String>> source, String letter) {
    final upper = letter.toUpperCase();
    final entries = source[upper];
    return entries != null && entries.isNotEmpty;
  }

  static bool _matchesEntry(
    Map<String, List<String>> source,
    String letter,
    String answer,
  ) {
    return _findEntry(source, letter, answer) != null;
  }

  static String? _findEntry(
    Map<String, List<String>> source,
    String letter,
    String answer,
  ) {
    final upper = letter.toUpperCase();
    final entries = source[upper];
    if (entries == null) {
      return null;
    }
    final normalizedAnswer = _normalize(answer);
    for (final entry in entries) {
      if (_normalize(entry) == normalizedAnswer) {
        return entry;
      }
    }
    return null;
  }

  static bool _matchesKeywordPlace(String letter, String answer) {
    final normalized = _normalize(answer);
    if (!normalized.startsWith(letter.toUpperCase())) {
      return false;
    }

    for (final keyword in _genericPlaceKeywords) {
      if (normalized.contains(keyword)) {
        return true;
      }
    }
    return false;
  }

  static String? _lastAlphabeticLetter(String value) {
    final matches = RegExp(r'[A-Z]').allMatches(value.toUpperCase());
    if (matches.isEmpty) {
      return null;
    }
    return matches.last.group(0);
  }

  static final RegExp _nonAlphaNumericSpace = RegExp(r'[^A-Z0-9 ]');
  static final RegExp _whitespace = RegExp(r'\s+');

  static const Set<String> _genericPlaceKeywords = {
    'AIRPORT',
    'ALLEY',
    'APARTMENT',
    'AQUARIUM',
    'ARCADE',
    'ART GALLERY',
    'AVENUE',
    'BAKERY',
    'BALLROOM',
    'BANK',
    'BARN',
    'BASEMENT',
    'BATHROOM',
    'BEACH',
    'BEDROOM',
    'BOOKSTORE',
    'BRIDGE',
    'BUILDING',
    'BUS STOP',
    'CAMPGROUND',
    'CAFE',
    'CAMPUS',
    'CASTLE',
    'CENTER',
    'CHAMBER',
    'CHURCH',
    'CITY',
    'CLASSROOM',
    'CLINIC',
    'CLOSET',
    'CLUB',
    'COLLEGE',
    'COMMUNITY CENTER',
    'COURT',
    'COURTYARD',
    'DEPARTMENT STORE',
    'DESERT',
    'DINER',
    'DOCK',
    'DORM',
    'FACTORY',
    'FARM',
    'FIELD',
    'FOREST',
    'GARAGE',
    'GARDEN',
    'GYM',
    'GYMNASIUM',
    'HALL',
    'HARBOR',
    'HOSPITAL',
    'HOTEL',
    'HOUSE',
    'ISLAND',
    'JAIL',
    'JUNGLE',
    'KINDERGARTEN',
    'KITCHEN',
    'LAB',
    'LABORATORY',
    'LIBRARY',
    'LOBBY',
    'LOUNGE',
    'MARKET',
    'MALL',
    'MARINA',
    'MUSEUM',
    'NEIGHBORHOOD',
    'NURSERY',
    'OBSERVATORY',
    'OFFICE',
    'PARK',
    'PARKING LOT',
    'PHARMACY',
    'PIER',
    'PLAYGROUND',
    'PLAZA',
    'POLICE STATION',
    'PRISON',
    'PORT',
    'POST OFFICE',
    'RESTAURANT',
    'RESORT',
    'ROOM',
    'SALON',
    'SANCTUARY',
    'SCHOOL',
    'SHOP',
    'STADIUM',
    'STORE',
    'STREET',
    'STUDIO',
    'SUBWAY',
    'SUPERMARKET',
    'TEMPLE',
    'THEATER',
    'TOWER',
    'TUNNEL',
    'UNIVERSITY',
    'WAREHOUSE',
    'WATERPARK',
    'WHARF',
    'WORKSHOP',
    'YARD',
    'ZOO',
  };

  static String _normalize(String value) {
    final upper = value.toUpperCase();
    final cleaned = upper.replaceAll(_nonAlphaNumericSpace, ' ');
    return cleaned.replaceAll(_whitespace, ' ').trim();
  }
}

class Riddle {
  const Riddle({required this.prompt, required this.answer});

  factory Riddle.fromJson(Map<String, dynamic> json) => Riddle(
        prompt: json['prompt'] as String? ?? '',
        answer: json['answer'] as String? ?? '',
      );

  final String prompt;
  final String answer;
}
