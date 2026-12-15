// Nexim design gallery.
//
// Renders the redesigned building blocks (header, EID readout, action
// buttons, profile cards, empty state and navigation dock) with sample data,
// in dark and light, without needing a card reader or the Rust core:
//
//     flutter run -d macos -t lib/main_design_preview.dart
//
// (any desktop device; the web target is not supported because the app's
// reader packages use dart:ffi). `?page=empty` / [page] switches to the
// "connect a reader" screen. test/design/design_preview_test.dart renders
// the same gallery to PNG.
//
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/app_localizations.dart';
import 'models/euicc_profile.dart';
import 'theme/app_theme.dart';
import 'widgets/profile_card.dart';
import 'widgets/profiles_screen/action_button.dart';
import 'widgets/common/nexim_ui.dart';
import 'widgets/profiles_screen/euicc_hero_card.dart';
import 'widgets/profiles_screen/state_messages.dart';

void main() => runApp(const _PreviewApp());

class _PreviewApp extends StatelessWidget {
  const _PreviewApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nexim · Design preview',
      theme: AppTheme.theme(false),
      darkTheme: AppTheme.theme(true),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const NeximDesignGallery(),
    );
  }
}

class NeximDesignGallery extends StatelessWidget {
  const NeximDesignGallery({super.key, this.page});

  final String? page;

  @override
  Widget build(BuildContext context) {
    final page = this.page ?? Uri.base.queryParameters['page'] ?? 'profiles';
    return Scaffold(
      backgroundColor: const Color(0xFF1A1D24),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.all(24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PhoneFrame(dark: true, page: page),
              const SizedBox(width: 32),
              _PhoneFrame(dark: false, page: page),
            ],
          ),
        ),
      ),
    );
  }
}

class _PhoneFrame extends StatelessWidget {
  const _PhoneFrame({required this.dark, required this.page});

  final bool dark;
  final String page;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 390,
      height: 844,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(44),
        border: Border.all(color: Colors.black, width: 8),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(36),
        child: Theme(
          data: AppTheme.theme(dark),
          child: MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(size: const Size(390, 844), padding: EdgeInsets.zero),
            child: Material(
              type: MaterialType.transparency,
              child: Builder(
                builder: (context) => DefaultTextStyle(
                  style: AppTheme.defaultFont(
                    fontSize: 14,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  child: page == 'empty'
                      ? const _EmptyScreen()
                      : const _ProfilesScreen(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AppBarRow extends StatelessWidget {
  const _AppBarRow();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 12, 6),
      child: Row(
        children: [
          const NeximMark(size: 30),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GradientText(
                'Nexim',
                style: AppTheme.defaultFont(
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.4,
                  height: 1.0,
                ),
              ),
              Text(
                '2.8.2 · eUICC Studio',
                style: TextStyle(
                  fontSize: 10,
                  letterSpacing: 0.6,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.qr_code_scanner_rounded),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.tune_rounded)),
        ],
      ),
    );
  }
}

class _ReaderPill extends StatelessWidget {
  const _ReaderPill();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: NeximColors.success,
              boxShadow: [
                BoxShadow(
                  color: NeximColors.success.withValues(alpha: 0.6),
                  blurRadius: 8,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.bluetooth_rounded, size: 18),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'BLE · SCT-BT-8F21A0',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Icon(
            Icons.expand_more_rounded,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ],
      ),
    );
  }
}

class _ProfilesScreen extends StatelessWidget {
  const _ProfilesScreen();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final profiles = [
      EuiccProfile(
        iccid: '8944110068256270014',
        nickname: 'Travel · EU Roaming',
        serviceProviderName: 'Orbit Mobile',
        enabled: true,
        mcc: '234',
        mnc: '10',
        tags: const ['Data', 'Primary'],
      ),
      EuiccProfile(
        iccid: '8981100026512345678',
        nickname: 'Tokyo Work Line',
        serviceProviderName: 'Sakura Telecom',
        enabled: false,
        mcc: '440',
        mnc: '10',
        tags: const ['Work'],
      ),
      EuiccProfile(
        iccid: '8962100012000098765',
        nickname: 'Jakarta Daily',
        serviceProviderName: 'Nusantara Cell',
        enabled: false,
        mcc: '510',
        mnc: '10',
      ),
      EuiccProfile(
        iccid: '8900000000000000001',
        name: 'GSMA Test Profile',
        serviceProviderName: 'GSMA',
        enabled: false,
        profileClass: 0,
      ),
    ];
    return Stack(
      children: [
        Positioned.fill(
          child: ColoredBox(
            color: theme.scaffoldBackgroundColor,
            child: const NeximAurora(),
          ),
        ),
        Column(
          children: [
            const _AppBarRow(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const _ReaderPill(),
                  const SizedBox(height: 10),
                  EuiccHeroCard(
                    eid: '89049032007008882600123456789012',
                    showFullEid: false,
                    onToggleEidVisibility: () {},
                    onContextMenu: (_) {},
                    profileCount: profiles.length,
                    activeCount: 1,
                    actions: Row(
                      children: [
                        ActionButton(
                          icon: Icons.notifications_outlined,
                          label: 'Notifications',
                          badgeCount: 3,
                          onPressed: () {},
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: SizedBox(
                            height: 52,
                            child: FilledButton.icon(
                              clipBehavior: Clip.antiAlias,
                              onPressed: () {},
                              style: FilledButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              icon: const Icon(Icons.add_rounded, size: 22),
                              label: const Text(
                                'Download Profile',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: NeximSectionLabel('Profiles'),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  for (final p in profiles)
                    ProfileCard(profile: p, onToggle: (_) {}, onMenu: () {}),
                ],
              ),
            ),
            const _Dock(),
          ],
        ),
      ],
    );
  }
}

class _EmptyScreen extends StatelessWidget {
  const _EmptyScreen();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Stack(
      children: [
        Positioned.fill(
          child: ColoredBox(
            color: theme.scaffoldBackgroundColor,
            child: const NeximAurora(),
          ),
        ),
        Column(
          children: [
            const _AppBarRow(),
            Expanded(
              child: NoReadersState(
                isLoading: false,
                onConnectRemote: () {},
                onReaderSelected: (_) {},
                onReadersLoaded: () async {},
              ),
            ),
            const _Dock(),
          ],
        ),
      ],
    );
  }
}

class _Dock extends StatelessWidget {
  const _Dock();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget item(IconData icon, String label, bool active) {
      final color = active
          ? theme.colorScheme.primary
          : AppTheme.onSurfaceSubtle(context);
      return Expanded(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
              decoration: BoxDecoration(
                gradient: active
                    ? LinearGradient(
                        colors: [
                          NeximColors.cyan.withValues(alpha: 0.18),
                          NeximColors.violet.withValues(alpha: 0.18),
                        ],
                      )
                    : null,
                borderRadius: BorderRadius.circular(16),
              ),
              child: active
                  ? ShaderMask(
                      blendMode: BlendMode.srcIn,
                      shaderCallback: NeximGradients.signal.createShader,
                      child: Icon(icon, size: 22),
                    )
                  : Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 3),
              width: active ? 16 : 0,
              height: 3,
              decoration: BoxDecoration(
                gradient: NeximGradients.signalHorizontal,
                borderRadius: BorderRadius.circular(2),
                boxShadow: [
                  BoxShadow(
                    color: NeximColors.cyan.withValues(alpha: 0.6),
                    blurRadius: 6,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 18),
      child: GlassPanel(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              item(Icons.sim_card, 'Manage', true),
              item(Icons.sms_outlined, 'Messages', false),
              item(Icons.explore_outlined, 'Store', false),
            ],
          ),
        ),
      ),
    );
  }
}
