/// FILE: lib/modules/radio/services/radio_service.dart
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/station_model.dart';
import 'radio_db_service.dart';

/// Client for the free, keyless Radio Browser API used to search stations
/// and browse them by category (genre tag).
class RadioService {
  RadioService({
    RadioDbService? radioDbService,
    http.Client? client,
    DateTime Function()? now,
  })  : _radioDbService = radioDbService ?? RadioDbService(),
        _client = client ?? http.Client(),
        _now = now ?? DateTime.now;

  final RadioDbService _radioDbService;
  final http.Client _client;
  final DateTime Function() _now;

  static const _base = 'https://de1.api.radio-browser.info/json';

  static const categories = [
    'News',
    'Music',
    'Sports',
    'Talk',
    'Jazz',
    'Classical',
    'Pop',
    'Rock',
  ];
  static const fallbackStations = [
    StationModel(
      id: 'groove-salad-somafm',
      name: 'Groove Salad (SomaFM)',
      streamUrl: 'https://ice1.somafm.com/groovesalad-128-mp3',
      category: 'Music',
      country: 'United States',
    ),
  ];

  Future<List<StationModel>> search(String query) async {
    if (query.trim().isEmpty) return [];
    final uri = Uri.parse('$_base/stations/search').replace(queryParameters: {
      'name': query,
      'limit': '30',
      'hidebroken': 'true',
    });
    return _fetch(uri);
  }

  Future<List<StationModel>> byCategory(String category) async {
    final uri = Uri.parse(
      '$_base/stations/bytag/${Uri.encodeComponent(category.toLowerCase())}',
    ).replace(queryParameters: {'limit': '30', 'hidebroken': 'true'});
    return _fetch(uri);
  }

  Future<List<StationModel>> topStations() async {
    final uri = Uri.parse('$_base/stations/topclick/30').replace(
      queryParameters: {'hidebroken': 'true'},
    );
    return _fetch(uri);
  }

  Future<List<StationModel>> _fetch(Uri uri) async {
    late http.Response response;
    try {
      response = await _client.get(uri, headers: {
        'User-Agent': 'OmniToolkit/1.0 (+https://github.com/omnitoolkit)',
        'Accept': 'application/json',
      }).timeout(const Duration(seconds: 12));
    } catch (_) {
      return _offlineFallback();
    }
    if (response.statusCode != 200) return _offlineFallback();
    final list = jsonDecode(response.body) as List<dynamic>;
    final uniqueStations = <String, StationModel>{};
    for (final record in list.whereType<Map<String, dynamic>>()) {
      if (!_hasRecentSuccessfulCheck(record)) continue;
      final station = StationModel.fromJson(record);
      if (_isSafePublicStation(station)) {
        uniqueStations.putIfAbsent(station.streamUrl, () => station);
      }
    }
    final stations = uniqueStations.values.toList();
    return stations.isEmpty ? await _offlineFallback() : stations;
  }

  /// Offline streams imported from assets/data/radio_streams.json, with a
  /// verified SomaFM stream as a last resort if the database is empty.
  Future<List<StationModel>> _offlineFallback() async {
    try {
      final offline = await _radioDbService.loadStreams();
      if (offline.isNotEmpty) return offline;
    } catch (_) {}
    return fallbackStations;
  }

  bool _hasRecentSuccessfulCheck(Map<String, dynamic> record) {
    final lastCheckOk = record['lastcheckok'];
    if (lastCheckOk != 1 && lastCheckOk != '1') return false;

    final checkedAt = DateTime.tryParse(
      record['lastcheckoktime_iso8601'] as String? ??
          record['lastchecktime_iso8601'] as String? ??
          '',
    );
    if (checkedAt == null) return false;
    final age = _now().toUtc().difference(checkedAt.toUtc());
    return !age.isNegative && age <= const Duration(days: 7);
  }

  void dispose() => _client.close();

  bool _isSafePublicStation(StationModel station) {
    if (station.streamUrl.isEmpty) return false;
    if (!station.streamUrl.startsWith('https://')) return false;
    final text = '${station.name} ${station.category}'.toLowerCase();
    const blockedTerms = [
      'premium',
      'paid',
      'commercial license',
      'subscription',
      'paywall',
    ];
    return !blockedTerms.any(text.contains);
  }
}
