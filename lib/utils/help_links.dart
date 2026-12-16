import 'package:url_launcher/url_launcher.dart';

import '../adapter/omapi/omapi_safety.dart';
import 'apdu_exception.dart';
import 'error_codes.dart';

/// Pages of the support site (https://exim.pakteguh.com). The anchors match
/// the `id`s of the troubleshooting answers in support-site/public/index.html,
/// which open automatically when linked.
class HelpLinks {
  HelpLinks._();

  static const String base = String.fromEnvironment(
    'NEXIM_HELP_URL',
    defaultValue: 'https://exim.pakteguh.com/',
  );

  static const String home = base;
  static const String troubleshooting = '$base#masalah';
  static const String faq = '$base#faq';
  static const String accessDenied = '$base#access-denied';
  static const String noCard = '$base#no-card';
  static const String staleChannel = '$base#stale';
  static const String downloadFailed = '$base#download-gagal';
  static const String noSignal = '$base#sinyal';
  static const String cardBusy = '$base#busy';

  /// The most specific help page for [error].
  static String forError(Object error) {
    if (isOmapiStaleChannelError(error)) return staleChannel;
    if (error is AppException) {
      switch (error.code) {
        case AppErrorCode.ERROR_OMAPI_SECURITYEXCEPTION:
        case AppErrorCode.ERROR_OMAPI_PERMISSION_DENIED:
          return accessDenied;
        case AppErrorCode.ERROR_CARD_NOT_PRESENT:
        case AppErrorCode.ERROR_APPLICATION_NOT_FOUND:
          return noCard;
        default:
          break;
      }
    }
    if (error is ConditionOfUseNotSatisfiedException) return staleChannel;
    final text = error.toString().toLowerCase();
    if (text.contains('busy')) return cardBusy;
    if (text.contains('access denied') || text.contains('securityexception')) {
      return accessDenied;
    }
    return troubleshooting;
  }

  static Future<void> open(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }
}
