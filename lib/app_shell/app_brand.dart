import 'package:flutter/painting.dart';
import 'package:fmavn_api_client/fmavn_api_client.dart';

import '../app_theme/color_tokens.dart';

/// Everything that makes this app FixMeApp and not FixMeApp - Partners, apart
/// from its texts in `lib/l10n`. The rest of `lib/` is the same in both apps
/// (fmavn-contracts ADR 0013), so a difference between them belongs here.
abstract final class AppBrand {
  /// Sent as `app` when signing in; it decides which role the account gets.
  static const ClientApp clientApp = ClientApp.customer;

  /// Shown next to the logo; a brand name, so it is never translated.
  static String? get topbarLabel => null;

  /// Errors need a sign when their colour alone does not stand out.
  static bool get showsErrorSign => false;

  static const ColorTokens lightColors = ColorTokens(
    pageBackground: Color(0xFFFFFFFF),
    primaryText: Color(0xFF0E1330),
    secondaryText: Color(0xFF535A78),
    topbarBackground: Color(0xFFE8F6F6),
    buttonBackground: Color(0xFF0B7474),
    buttonText: Color(0xFFFFFFFF),
    linkText: Color(0xFF0B7474),
    errorText: Color(0xFFC4141A),
    fieldBackground: Color(0xFFFFFFFF),
    fieldBorder: Color(0xFF7F87A5),
    focusBorder: Color(0xFF0FA3A3),
    focusRing: Color(0xFF0FA3A3),
    selectedRow: Color(0xFFE8F6F6),
    sheetScrim: Color(0x800E1330),
    leftRoof: Color(0xFFF2272C),
    rightRoof: Color(0xFF0FA3A3),
    labelBackground: Color(0xFF0B7474),
    labelText: Color(0xFFFFFFFF),
  );

  static const ColorTokens darkColors = ColorTokens(
    pageBackground: Color(0xFF1D2338),
    primaryText: Color(0xFFCDD3E2),
    secondaryText: Color(0xFFA0A8C0),
    topbarBackground: Color(0xFF22364A),
    buttonBackground: Color(0xFF1F7072),
    buttonText: Color(0xFFE3EDF0),
    linkText: Color(0xFF6DBDBC),
    errorText: Color(0xFFEBA0A1),
    fieldBackground: Color(0xFF262D45),
    fieldBorder: Color(0xFF76809F),
    focusBorder: Color(0xFF0FA3A3),
    focusRing: Color(0xFF0FA3A3),
    selectedRow: Color(0xFF2B3A50),
    sheetScrim: Color(0x8C080B18),
    leftRoof: Color(0xFFB8474B),
    rightRoof: Color(0xFF2C8080),
    labelBackground: Color(0xFF1F7072),
    labelText: Color(0xFFE3EDF0),
  );
}
