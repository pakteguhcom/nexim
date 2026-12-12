// Renders the Nexim design gallery (lib/main_design_preview.dart) to PNG with
// the real app fonts. Off by default; run it with:
//
//     NEXIM_RENDER=1 flutter test test/design --update-goldens
//
// The images are written to test/design/goldens/.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nlpa2/l10n/app_localizations.dart';
import 'package:nlpa2/main_design_preview.dart';
import 'package:nlpa2/theme/app_theme.dart';

Future<void> _loadFont(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final p in paths) {
    final bytes = File(p).readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await loader.load();
}

void main() {
  final enabled = Platform.environment.containsKey('NEXIM_RENDER');

  setUpAll(() async {
    if (!enabled) return;
    TestWidgetsFlutterBinding.ensureInitialized();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => Directory.systemTemp.path,
        );
    GoogleFonts.config.allowRuntimeFetching = false;
    final flutterRoot =
        Platform.environment['FLUTTER_ROOT'] ?? '/opt/flutter';
    await _loadFont('MaterialIcons', [
      '$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    ]);
  });

  for (final page in ['profiles', 'empty']) {
    testWidgets('design gallery: $page', (tester) async {
      tester.view.physicalSize = const Size(900, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.theme(true),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: NeximDesignGallery(page: page),
        ),
      );
      await tester.runAsync(() async {
        await GoogleFonts.pendingFonts().timeout(
          const Duration(seconds: 10),
          onTimeout: () => const [],
        );
        await Future<void>.delayed(const Duration(milliseconds: 300));
      });
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      await expectLater(
        find.byType(NeximDesignGallery),
        matchesGoldenFile('goldens/nexim_$page.png'),
      );
      // Let image-cache housekeeping timers run out.
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(minutes: 1));
    }, skip: !enabled, timeout: const Timeout(Duration(minutes: 2)));
  }
}
