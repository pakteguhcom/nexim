import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/services/update_feed.dart';

/// updates/nexim.json and updates/exim.json are written by
/// scripts/nexim_feeds.py. Nexim and eXim are signed with different keys:
/// neither may ever be offered the other's APK.
void main() {
  const nexim = '798306e94848bab081c3c7164b10468069c6a2e3';
  const exim = 'c47350c7ba682b34a3e584a0d58463ea42b1ad73';

  Map<String, dynamic> load(String name) =>
      jsonDecode(File('updates/$name').readAsStringSync())
          as Map<String, dynamic>;

  Map<String, dynamic>? pick(Map<String, dynamic> feed, String sig) =>
      UpdateFeed.selectAndroid(
        feed['android'] as Map,
        variant: 'community',
        signatures: [sig],
        currentBuild: 0,
      );

  test('Nexim feed only offers Nexim-signed APKs', () {
    final feed = load('nexim.json');
    final offer = pick(feed, nexim);
    expect(offer, isNotNull);
    expect(offer!['download_url'], contains('com.pakteguh.nexim-'));
    expect(pick(feed, exim), isNull);
  });

  test('eXim feed only offers eXim-signed APKs', () {
    final feed = load('exim.json');
    final offer = pick(feed, exim);
    expect(offer, isNotNull);
    expect(offer!['download_url'], contains('/eXim-'));
    expect(pick(feed, nexim), isNull);
  });

  test('desktop builds read the std channel of the Nexim feed', () {
    final feed = load('nexim.json');
    for (final os in ['windows', 'linux']) {
      final offer = UpdateFeed.selectDesktop(
        feed[os] as Map,
        variant: 'std',
        currentBuild: 0,
      );
      expect(offer, isNotNull, reason: os);
    }
  });
}
