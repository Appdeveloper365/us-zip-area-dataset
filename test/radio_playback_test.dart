import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnitoolkit/modules/radio/models/station_model.dart';
import 'package:omnitoolkit/modules/radio/providers/radio_provider.dart';

void main() {
  group('StationModel', () {
    test('rejects null and malformed favicon values', () {
      for (final favicon in ['null', '  ', 'not-a-url']) {
        final station = StationModel.fromJson({
          'stationuuid': 'station',
          'name': 'Station',
          'url_resolved': 'https://example.com/stream',
          'favicon': favicon,
        });

        expect(station.favicon, isNull);
      }
    });

    test('keeps valid HTTP favicon values', () {
      final station = StationModel.fromJson({
        'stationuuid': 'station',
        'name': 'Station',
        'url_resolved': 'https://example.com/stream',
        'favicon': 'https://example.com/icon.png',
      });

      expect(station.favicon, 'https://example.com/icon.png');
    });
  });

  test('playback controller rejects invalid stream addresses', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    const station = StationModel(
      id: 'invalid',
      name: 'Invalid station',
      streamUrl: 'null',
      category: 'test',
      country: 'test',
    );

    await container.read(radioPlaybackControllerProvider).play(station);

    expect(container.read(currentStationProvider), isNull);
    expect(
      container.read(playbackErrorProvider),
      'This station has an invalid stream address.',
    );
  });
}
