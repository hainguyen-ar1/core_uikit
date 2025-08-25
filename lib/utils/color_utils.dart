import 'package:flutter/painting.dart';

final Color greyAppBar = HexColor.fromHex('#F9F9F9');
final Color blackTitle = HexColor.fromHex('#1F1F1F');
final Color darkGrey = HexColor.fromHex('#7C7C7C');
final Color disableGrey = HexColor.fromHex('#BDBDBD');
final Color lightGrey = HexColor.fromHex('#F0F0F0');
final Color shadowGrey = HexColor.fromHex('#F8F8F8');
final Color otpGrey = HexColor.fromHex('#C6C6C6');
final Color otpSendedGrey = HexColor.fromHex('#999999');
final Color primaryAppColor = HexColor.fromHex('#26276E'); //E95050   4F5154
final Color secondaryAppColor = HexColor.fromHex('#EC1C24');
final Color thirdAppColor = HexColor.fromHex('#8C8EFF');
final Color supportAppColor = HexColor.fromHex('#8C8EFF');
final Color successColor = HexColor.fromHex('#33CC99');
final Color infoColor = HexColor.fromHex('#077DF8');
final Color warningColor = HexColor.fromHex('#FF9900');
final Color yellow = HexColor.fromHex('#F9F921');
final Color errorColor = HexColor.fromHex('#EF4437');
// final Color lightGrey = HexColor.fromHex('#F4F4F4');
final Color defaultBackgroundColor = HexColor.fromHex('#FAFAFA');
final Color redBorder = HexColor.fromHex('#DC1A1A');
final Color shadowDarkGrey = HexColor.fromHex('#F1F1FA');
final Color white = HexColor.fromHex('#FFFFFF');
final Color black = HexColor.fromHex('#000000');
final Color green = HexColor.fromHex('#3BD682');
final Color blue = HexColor.fromHex('#4986E1');
final Color pink = HexColor.fromHex('#FB9193');
final Color light = HexColor.fromHex('#FCFCFC');
final Color hdiRed = HexColor.fromHex('#DA2128');
final Color blackLabel = HexColor.fromHex('#333333');
final Color subTextGreyColor = HexColor.fromHex('#484848');
final Color subTextVioletColor = HexColor.fromHex('#7879AE');
final Color lightVioletColor = HexColor.fromHex('#F5F6FF');
final Color badgeColor = HexColor.fromHex('#7A86A1');
final Color secondaryBackground = HexColor.fromHex('#E0F2FF');
//neutral
final Color neutral1 = HexColor.fromHex('#FAFAFA');
final Color neutral2 = HexColor.fromHex('#F5F5F5');
final Color neutral3 = HexColor.fromHex('#F0F0F0');
final Color neutral4 = HexColor.fromHex('#D9D9D9');
final Color neutral5 = HexColor.fromHex('#BFBFBF');
final Color neutral6 = HexColor.fromHex('#8C8C8C');
final Color neutral7 = HexColor.fromHex('#595959');
final Color neutral8 = HexColor.fromHex('#434343');
final Color neutral9 = HexColor.fromHex('#262626');
final Color neutral10 = HexColor.fromHex('#1F1F1F');
//error
final Color error1 = HexColor.fromHex('#FEE9EA');
final Color error2 = HexColor.fromHex('#FDCACD');
final Color error3 = HexColor.fromHex('#FBA0A5');
final Color error4 = HexColor.fromHex('#F9747B');
final Color error5 = HexColor.fromHex('#F74A53');
final Color error6 = HexColor.fromHex('#E82329');
final Color error7 = HexColor.fromHex('#C51E23');
final Color error8 = HexColor.fromHex('#A5191D');
final Color error9 = HexColor.fromHex('#841417');
final Color error10 = HexColor.fromHex('#681012');
//warning
final Color warning1 = HexColor.fromHex('#FFFBE6');
final Color warning2 = HexColor.fromHex('#FFF1B8');
final Color warning3 = HexColor.fromHex('#FFE58F');
final Color warning4 = HexColor.fromHex('#FFD666');
final Color warning5 = HexColor.fromHex('#FFC53D');
final Color warning6 = HexColor.fromHex('#FAAD14');
final Color warning7 = HexColor.fromHex('#D48806');
final Color warning8 = HexColor.fromHex('#AD6800');
final Color warning9 = HexColor.fromHex('#874D00');
final Color warning10 = HexColor.fromHex('#613400');
//orange 1 to 10
final Color orange1 = HexColor.fromHex('#FDF3EB');
final Color orange2 = HexColor.fromHex('#F9E1CF');
final Color orange3 = HexColor.fromHex('#F5CAA9');
final Color orange4 = HexColor.fromHex('#F1B282');
final Color orange5 = HexColor.fromHex('#EC9A5C');
final Color orange6 = HexColor.fromHex('#E88438');
final Color orange7 = HexColor.fromHex('#C57030');
final Color orange8 = HexColor.fromHex('#A55E28');
final Color orange9 = HexColor.fromHex('#844B20');
final Color orange10 = HexColor.fromHex('#683B19');

//success
final Color success1 = HexColor.fromHex('#EBFAF1');
final Color success2 = HexColor.fromHex('#C7F1D9');
final Color success3 = HexColor.fromHex('#9BE6BB');
final Color success4 = HexColor.fromHex('#6DDA9C');
final Color success5 = HexColor.fromHex('#41CF7E');
final Color success6 = HexColor.fromHex('#17C462');
final Color success7 = HexColor.fromHex('#14A753');
final Color success8 = HexColor.fromHex('#108B46');
final Color success9 = HexColor.fromHex('#0D7038');
final Color success10 = HexColor.fromHex('#0A582C');
//link&info
final Color link1 = HexColor.fromHex('#EFF3FF');
final Color link2 = HexColor.fromHex('#E7EDFF');
final Color link3 = HexColor.fromHex('#CDDBFF');
final Color link4 = HexColor.fromHex('#5E8AFF');
final Color link5 = HexColor.fromHex('#557CE6');
final Color link6 = HexColor.fromHex('#4B6ECC');
final Color link7 = HexColor.fromHex('#4768BF');
final Color link8 = HexColor.fromHex('#385399');
final Color link9 = HexColor.fromHex('#2A3E73');
final Color link10 = HexColor.fromHex('#213059');
//background
final Color bgrWhite = HexColor.fromHex('#FFFFFF');
final Color bgrGrey = HexColor.fromHex('#F5F5F5');
final Color bgrOverlay = HexColor.fromHex('#1F1F1F').withOpacity(0.6);
//layer green blue red yellow
final Color layerGreen = HexColor.fromHex('#E8F6EE');
final Color layerBlue = HexColor.fromHex('#F0F5FF');
final Color layerRed = HexColor.fromHex('#FEE9EA');
final Color layerYellow = HexColor.fromHex('#FFF7CC');
//stroke default disabled active
final Color strokeDefault = HexColor.fromHex('#DFDFDF');
final Color strokeDisabled = HexColor.fromHex('#F5F5F5');
final Color strokeActive = HexColor.fromHex('#2F54EB');
//divider
final Color divider = HexColor.fromHex('#F0F0F0');
//text primary secondary disabled white link green placeholder
final Color textPrimary = HexColor.fromHex('#1F1F1F');
final Color textSecondary = HexColor.fromHex('#8C8C8C');
final Color textDisabled = HexColor.fromHex('#D9D9D9');
final Color textWhite = HexColor.fromHex('#FFFFFF');
final Color textLink = HexColor.fromHex('#5E8AFF');
final Color textBlue = HexColor.fromHex('#1D39C4');
final Color textGreen = HexColor.fromHex('#12904C');
final Color textPlaceholder = HexColor.fromHex('#BFBFBF');
//icon color
final Color iconPrimary = HexColor.fromHex('#1F1F1F');
final Color iconSecondary = HexColor.fromHex('#8C8C8C');
final Color iconDisabled = HexColor.fromHex('#D9D9D9');
final Color iconWhite = HexColor.fromHex('#FFFFFF');
final Color iconLink = HexColor.fromHex('#5E8AFF');
final Color iconBlue = HexColor.fromHex('#1D39C4');
final Color iconGreen = HexColor.fromHex('#12904C');
final Color iconPlaceholder = HexColor.fromHex('#BFBFBF');
//field default disabled active
final Color fieldDefault = HexColor.fromHex('#D9D9D9');
final Color fieldDisabled = HexColor.fromHex('#DFDFDF');
final Color fieldActive = HexColor.fromHex('#2F54EB');
//button primary(default-hover-press) secondary(default-hover-press) disabled
final Color buttonPrimaryDefault = HexColor.fromHex('#2F54EB');
final Color buttonPrimaryHover = HexColor.fromHex('#2A4CD4');
final Color buttonPrimaryPress = HexColor.fromHex('#223EB5');
final Color buttonSecondaryDefault = HexColor.fromHex('#F5F5F5');
final Color buttonSecondaryHover = HexColor.fromHex('#F0F0F0');
final Color buttonSecondaryPress = HexColor.fromHex('#D9D9D9');
final Color buttonDisabled = HexColor.fromHex('#F0F0F0');
//semantic error warning success info
final Color semanticError = HexColor.fromHex('#F5222D');
final Color semanticWarning = HexColor.fromHex('#FAAD14');
final Color semanticSuccess = HexColor.fromHex('#17C462');
final Color semanticInfo = HexColor.fromHex('#5E8AFF');

//dark blue
final Color darkBlue100 = HexColor.fromHex('#0A1D43');
final Color darkBlue90 = HexColor.fromHex('#143A86');
final Color darkBlue80 = HexColor.fromHex('#1E57C9');
final Color darkBlue70 = HexColor.fromHex('#28740C');
final Color darkBlue60 = HexColor.fromHex('#329150');
final Color darkBlue50 = HexColor.fromHex('#3CBF93');
final Color darkBlue10 = HexColor.fromHex('#E7E9ED');
//grayScale
final Color grayScale = HexColor.fromHex('#1C1F2580');
final Color grayScale100 = HexColor.fromHex('#0A1D43');
final Color yellow75 = HexColor.fromHex('#FFCD4E');
final Color yellow10 = HexColor.fromHex('#FFF9E8');
final Color yellow50 = HexColor.fromHex('#FFDE89');
final Color yellow100 = HexColor.fromHex('#FFBC13');
final Color yellow25 = HexColor.fromHex('#FFEEC4');
final Color blue100 = HexColor.fromHex('#0D92F4');
final Color purple10 = HexColor.fromHex('#F4EFFF');
final Color purple100 = HexColor.fromHex('#8E59FF');
final Color purple50 = HexColor.fromHex('#5E8AFF');
final Color purple25 = HexColor.fromHex('#E7E9ED');
final Color purple75 = HexColor.fromHex('#D8D8D8');
final Color red75 = HexColor.fromHex('#FA896F');
final Color green10 = HexColor.fromHex('#F2F9E6');
final Color green50 = HexColor.fromHex('#FA896F');
final Color green75 = HexColor.fromHex('#FA896F');
final Color green100 = HexColor.fromHex('#FA896F');


extension HexColor on Color {
  static Color fromHex(String hexColor) {
    hexColor = hexColor.replaceAll("#", "");
    if (hexColor.length == 8) {
      hexColor = (hexColor.substring(6) + hexColor.substring(0, 6));
      return Color(int.parse(hexColor, radix: 16));
    } else if (hexColor.length == 6) {
      hexColor = "FF$hexColor";
    }
    return Color(int.parse(hexColor, radix: 16));
  }

  static int hexToInt(String hex) {
    int val = 0;
    int len = hex.length;
    for (int i = 0; i < len; i++) {
      int hexDigit = hex.codeUnitAt(i);
      if (hexDigit >= 48 && hexDigit <= 57) {
        val += (hexDigit - 48) * (1 << (4 * (len - 1 - i)));
      } else if (hexDigit >= 65 && hexDigit <= 70) {
        // A..F
        val += (hexDigit - 55) * (1 << (4 * (len - 1 - i)));
      } else if (hexDigit >= 97 && hexDigit <= 102) {
        // a..f
        val += (hexDigit - 87) * (1 << (4 * (len - 1 - i)));
      } else {
        throw const FormatException("Invalid hexadecimal value");
      }
    }
    return val;
  }

  /// Prefixes a hash sign if [leadingHashSign] is set to `true` (default is `true`).
  static String toHex(Color color, {bool leadingHashSign = true}) =>
      '${leadingHashSign ? '#' : ''}'
      '${color.alpha.toRadixString(16).padLeft(2, '0')}'
      '${color.red.toRadixString(16).padLeft(2, '0')}'
      '${color.green.toRadixString(16).padLeft(2, '0')}'
      '${color.blue.toRadixString(16).padLeft(2, '0')}';
}

Map<int, Color> getSwatch(Color color) {
  final hslColor = HSLColor.fromColor(color);
  final lightness = hslColor.lightness;

  /// if [500] is the default color, there are at LEAST five
  /// steps below [500]. (i.e. 400, 300, 200, 100, 50.) A
  /// divisor of 5 would mean [50] is a lightness of 1.0 or
  /// a color of #ffffff. A value of six would be near white
  /// but not quite.
  const lowDivisor = 6;

  /// if [500] is the default color, there are at LEAST four
  /// steps above [500]. A divisor of 4 would mean [900] is
  /// a lightness of 0.0 or color of #000000
  const highDivisor = 5;

  final lowStep = (1.0 - lightness) / lowDivisor;
  final highStep = lightness / highDivisor;

  return {
    50: (hslColor.withLightness(lightness + (lowStep * 5))).toColor(),
    100: (hslColor.withLightness(lightness + (lowStep * 4))).toColor(),
    200: (hslColor.withLightness(lightness + (lowStep * 3))).toColor(),
    300: (hslColor.withLightness(lightness + (lowStep * 2))).toColor(),
    400: (hslColor.withLightness(lightness + lowStep)).toColor(),
    500: (hslColor.withLightness(lightness)).toColor(),
    600: (hslColor.withLightness(lightness - highStep)).toColor(),
    700: (hslColor.withLightness(lightness - (highStep * 2))).toColor(),
    800: (hslColor.withLightness(lightness - (highStep * 3))).toColor(),
    900: (hslColor.withLightness(lightness - (highStep * 4))).toColor(),
  };
}
