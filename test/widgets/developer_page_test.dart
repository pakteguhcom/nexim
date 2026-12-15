// The "About the developer" page. With NEXIM_RENDER=1 it also renders
// test/design/goldens/developer_{dark,light}.png with the real fonts:
//
//     NEXIM_RENDER=1 flutter test test/widgets/developer_page_test.dart --update-goldens
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nlpa2/l10n/app_localizations.dart';
import 'package:nlpa2/pages/settings/developer_page.dart';
import 'package:nlpa2/theme/app_theme.dart';

Future<void> _loadFont(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final p in paths) {
    final bytes = File(p).readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await loader.load();
}

Widget _app({required bool dark}) => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: AppTheme.theme(dark),
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: AppLocalizations.supportedLocales,
  home: const DeveloperPage(),
);

void main() {
  final render = Platform.environment.containsKey('NEXIM_RENDER');

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => Directory.systemTemp.path,
        );
    GoogleFonts.config.allowRuntimeFetching = false;
    if (render) {
      final flutterRoot =
          Platform.environment['FLUTTER_ROOT'] ?? '/opt/flutter';
      await _loadFont('MaterialIcons', [
        '$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
      ]);
    }
  });

  testWidgets('shows the developer and every contact', (tester) async {
    tester.view.physicalSize = const Size(412, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_app(dark: true));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text(DeveloperInfo.name), findsOneWidget);
    expect(find.text(DeveloperInfo.website), findsOneWidget);
    expect(find.text(DeveloperInfo.email), findsOneWidget);
    expect(find.text(DeveloperInfo.whatsAppDisplay), findsOneWidget);
    expect(DeveloperInfo.whatsAppUri.toString(), 'https://wa.me/6285226447000');
    expect(DeveloperInfo.emailUri.toString(), 'mailto:admin@pakteguh.com');

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 1));
  });

  for (final dark in [true, false]) {
    final name = dark ? 'dark' : 'light';
    testWidgets('render developer page ($name)', (tester) async {
      tester.view.physicalSize = const Size(824, 2700);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_app(dark: dark));
      await tester.runAsync(() async {
        await GoogleFonts.pendingFonts().timeout(
          const Duration(seconds: 10),
          onTimeout: () => const [],
        );
        await Future<void>.delayed(const Duration(milliseconds: 300));
      });
      await tester.pump(const Duration(milliseconds: 1200));

      await expectLater(
        find.byType(DeveloperPage),
        matchesGoldenFile('../design/goldens/developer_$name.png'),
      );
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(minutes: 1));
    }, skip: !render);
  }
}
