// Renders real app screens to PNG for design review. Off by default:
//
//     NEXIM_RENDER=1 flutter test test/design/screens_render_test.dart --update-goldens
//
// Output: test/design/goldens/screens/<name>_<theme>.png
import 'package:nlpa2/pages/download_profile_page.dart';
import 'package:nlpa2/adapter/omapi/omapi_adapter.dart';
import 'package:nlpa2/adapter/euicc_adapter.dart';
import 'package:nlpa2/logic/profile_manager.dart';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nlpa2/l10n/app_localizations.dart';
import 'package:nlpa2/pages/aram_info_page.dart';
import 'package:nlpa2/pages/main_tab_screen.dart';
import 'package:nlpa2/pages/settings/developer_page.dart';
import 'package:nlpa2/pages/settings/display_settings_page.dart';
import 'package:nlpa2/pages/settings/notifications_settings_page.dart';
import 'package:nlpa2/pages/settings/reader_types_settings_page.dart';
import 'package:nlpa2/pages/settings/redaction_settings_page.dart';
import 'package:nlpa2/pages/settings/tags_and_reminders_page.dart';
import 'package:nlpa2/pages/settings_page.dart';
import 'package:nlpa2/pages/onboarding_page.dart';
import 'package:nlpa2/utils/error_codes.dart';
import 'package:nlpa2/widgets/profiles_screen/error_state.dart';
import 'package:nlpa2/widgets/profiles_screen/state_messages.dart';
import 'package:nlpa2/models/asn1/rsp_definitions.g.dart'
    show EUICCInfo2, EuiccConfiguredDataResponse;
import 'package:nlpa2/theme/app_theme.dart';
import 'package:nlpa2/widgets/common/premium_dialogs.dart';
import 'package:nlpa2/widgets/euicc_info_dialog.dart';

import '../models/asn1/asn1_hex.dart';
import '../widgets/euicc_info_dialog_test_data.dart';

/// Opens a dialog over an empty screen after the first frame.
class _DialogLauncher extends StatefulWidget {
  const _DialogLauncher(this.open);
  final void Function(BuildContext context) open;
  @override
  State<_DialogLauncher> createState() => _DialogLauncherState();
}

class _DialogLauncherState extends State<_DialogLauncher> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => widget.open(context));
  }

  @override
  Widget build(BuildContext context) => const Scaffold();
}

Future<void> _loadFont(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final p in paths) {
    final bytes = File(p).readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await loader.load();
}

final Map<String, Widget Function()> screens = {
  'main': () => const MainTabScreen(),
  'settings': () => const SettingsPage(),
  'display': () => const DisplaySettingsPage(),
  'readers': () => const ReaderTypesSettingsPage(),
  'notif_settings': () => const NotificationSettingsPage(),
  'redaction': () => const RedactionSettingsPage(),
  'tags': () => const TagsAndRemindersPage(),
  'aram': () => const AramInfoPage(),
  'developer': () => const DeveloperPage(),
  'onboarding': () => const OnboardingPage(),
  'error_stale': () => Scaffold(
    body: ErrorState(
      error: AppException(
        AppErrorCode.ERROR_OMAPI_CHANNEL_OPEN_FAILED,
        message: 'OMAPI channel handle 3 is stale',
      ),
      onRetry: () {},
    ),
  ),
  'error_generic': () => Scaffold(
    body: ErrorState(error: StateError('6A88 referenced data not found'), onRetry: () {}),
  ),
  'access_denied': () => Scaffold(
    body: AramFailedState(onRetry: () {}, onAboutAram: () {}),
  ),
  'download': () {
    final adapter = OmapiAdapter();
    return DownloadProfilePage(
      profileManager: ProfileManager(adapter),
      adapter: adapter,
      reader: Reader(id: 'omapi:SIM1', name: 'SIM1', source: adapter),
    );
  },
  'dialog_confirm': () => _DialogLauncher(
    (c) => PremiumDialogs.showConfirmDialog(
      context: c,
      title: 'Delete profile?',
      message: 'This removes the profile from the eUICC. It cannot be undone.',
      confirmLabel: 'Delete',
      isDestructive: false,
    ),
  ),
  'dialog_euicc': () => _DialogLauncher(
    (c) => EuiccInfoDialog.show(
      c,
      EUICCInfo2.decode(fromHex(kEuiccInfo2Hex)),
      configured: EuiccConfiguredDataResponse.decode(fromHex(kConfiguredHex)),
    ),
  ),
};

void main() {
  final enabled = Platform.environment.containsKey('NEXIM_RENDER');
  final only = Platform.environment['NEXIM_SCREENS']?.split(',');
  final themes = (Platform.environment['NEXIM_THEMES'] ?? 'dark').split(',');
  final localeName = Platform.environment['NEXIM_LOCALE'];
  final textScale =
      double.tryParse(Platform.environment['NEXIM_TEXT_SCALE'] ?? '') ?? 1.0;
  final suffix = [
    if (localeName != null) localeName,
    if (textScale != 1.0) 'x$textScale',
  ].map((s) => '_$s').join();

  setUpAll(() async {
    if (!enabled) return;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => Directory.systemTemp.path,
        );
    GoogleFonts.config.allowRuntimeFetching = false;
    final flutterRoot = Platform.environment['FLUTTER_ROOT'] ?? '/opt/flutter';
    await _loadFont('MaterialIcons', [
      '$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    ]);
  });

  for (final entry in screens.entries) {
    for (final theme in themes) {
      final skip = !enabled || (only != null && !only.contains(entry.key));
      testWidgets('screen ${entry.key} ($theme)', (tester) async {
        final h = double.tryParse(
              Platform.environment['NEXIM_HEIGHT'] ?? '',
            ) ??
            915;
        tester.view.physicalSize = Size(412 * 2, h * 2);
        tester.view.devicePixelRatio = 2.0;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.theme(theme == 'dark'),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            locale: localeName == null ? null : Locale(localeName),
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(textScale)),
              child: child!,
            ),
            home: entry.value(),
          ),
        );
        await tester.runAsync(() async {
          await GoogleFonts.pendingFonts().timeout(
            const Duration(seconds: 10),
            onTimeout: () => const [],
          );
          await Future<void>.delayed(const Duration(milliseconds: 400));
        });
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 300));
        }
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/screens/${entry.key}_$theme$suffix.png'),
        );
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(minutes: 1));
      }, skip: skip);
    }
  }
}
