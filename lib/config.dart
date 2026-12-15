import 'utils/platform_adapter.dart';

bool get kIsPrivileged =>
    const bool.fromEnvironment('PRIVILEGED_BUILD', defaultValue: false) &&
    PlatformX.isAndroid;

bool get kIsEsim9 =>
    const bool.fromEnvironment('ESIM9_BUILD', defaultValue: false);

/// Sentry is part of the 9eSIM build only. Both are compile-time constants, so
/// every other build drops the reporting code and ignores a DSN it is given.
const String kSentryDsn = bool.fromEnvironment('ESIM9_BUILD')
    ? String.fromEnvironment('SENTRY_DSN')
    : '';
const bool kSentryEnabled = kSentryDsn != '';

/// Services run by the upstream NekokoLPA project (Nekoko Cloud statistics,
/// operator icons, ICCID status lookup, web CORS proxies, product links).
/// Nexim does not use them unless a build opts in with
/// `--dart-define=NEXIM_UPSTREAM_SERVICES=true` (only with the upstream
/// operator's permission).
const bool kUpstreamServices = bool.fromEnvironment('NEXIM_UPSTREAM_SERVICES');

class AppConfig {
  /// Display name. The eXim compat build passes NEXIM_APP_NAME=eXim.
  static const String appName =
      String.fromEnvironment('NEXIM_APP_NAME', defaultValue: 'Nexim');
}
