import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:omnitoolkit/modules/radio/services/radio_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('bundled radio list contains only audited live stations', () async {
    final raw = await rootBundle.loadString('assets/data/radio_streams.json');
    final stations = jsonDecode(raw) as List<dynamic>;

    expect(stations, hasLength(7));
    expect(
      stations.every((entry) => (entry as Map<String, dynamic>)['url']
          .toString()
          .startsWith('https://')),
      isTrue,
    );
    expect(
      stations.any((entry) =>
          (entry as Map<String, dynamic>)['name'] == 'OmniToolkit Test Stream'),
      isFalse,
    );
  });

  test('live list removes failed, stale, unsafe, junk, and duplicate URLs',
      () async {
    final records = [
      _station(
        id: 'healthy',
        name: 'Healthy Radio',
        url: 'https://example.com/live.mp3',
        checkedAt: '2026-08-28T12:00:00Z',
      ),
      _station(
        id: 'duplicate',
        name: 'Duplicate Radio',
        url: 'https://example.com/live.mp3',
        checkedAt: '2026-08-28T12:00:00Z',
      ),
      _station(
        id: 'failed',
        name: 'Failed Radio',
        url: 'https://example.com/failed.mp3',
        checkedAt: '2026-08-28T12:00:00Z',
        lastCheckOk: 0,
      ),
      _station(
        id: 'stale',
        name: 'Stale Radio',
        url: 'https://example.com/stale.mp3',
        checkedAt: '2026-08-10T12:00:00Z',
      ),
      _station(
        id: 'unsafe',
        name: 'Unsafe Radio',
        url: 'http://example.com/live.mp3',
        checkedAt: '2026-08-28T12:00:00Z',
      ),
      _station(
        id: 'junk',
        name: 'Premium subscription radio',
        url: 'https://example.com/premium.mp3',
        checkedAt: '2026-08-28T12:00:00Z',
      ),
    ];
    final client = MockClient(
      (_) async => http.Response(jsonEncode(records), 200),
    );
    final service = RadioService(
      client: client,
      now: () => DateTime.utc(2026, 8, 29, 12),
    );
    addTearDown(service.dispose);

    final stations = await service.topStations();

    expect(stations, hasLength(1));
    expect(stations.single.id, 'healthy');
  });
}

Map<String, dynamic> _station({
  required String id,
  required String name,
  required String url,
  required String checkedAt,
  int lastCheckOk = 1,
}) =>
    {
      'stationuuid': id,
      'name': name,
      'url_resolved': url,
      'tags': 'music',
      'country': 'Test',
      'lastcheckok': lastCheckOk,
      'lastcheckoktime_iso8601': checkedAt,
    };
