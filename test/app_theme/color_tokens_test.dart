import 'package:flutter_test/flutter_test.dart';
import 'package:fmavn_app_customer/app_shell/app_brand.dart';
import 'package:fmavn_app_customer/app_theme/color_tokens.dart';

/// Order of the table in FMA-92.
List<int> listTableColors(ColorTokens colorTokens) => [
  for (final tokenColor in [
    colorTokens.pageBackground,
    colorTokens.primaryText,
    colorTokens.secondaryText,
    colorTokens.topbarBackground,
    colorTokens.buttonBackground,
    colorTokens.buttonText,
    colorTokens.linkText,
    colorTokens.errorText,
    colorTokens.fieldBackground,
    colorTokens.fieldBorder,
  ])
    tokenColor.toARGB32() & 0xFFFFFF,
];

void main() {
  test('light colours match the design', () {
    expect(listTableColors(AppBrand.lightColors), [
      0xFFFFFF,
      0x0E1330,
      0x535A78,
      0xE8F6F6,
      0x0B7474,
      0xFFFFFF,
      0x0B7474,
      0xC4141A,
      0xFFFFFF,
      0x7F87A5,
    ]);
  });

  test('dark colours match the design', () {
    expect(listTableColors(AppBrand.darkColors), [
      0x1D2338,
      0xCDD3E2,
      0xA0A8C0,
      0x22364A,
      0x1F7072,
      0xE3EDF0,
      0x6DBDBC,
      0xEBA0A1,
      0x262D45,
      0x76809F,
    ]);
  });
}
