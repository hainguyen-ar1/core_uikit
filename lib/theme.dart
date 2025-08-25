import 'package:com_uikit/data/theme_response.dart';
import 'package:com_uikit/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:com_uikit/utils/color_utils.dart';
import 'package:com_uikit/gen/fonts.gen.dart';
import 'dart:io' show Platform;

enum AppTheme { none, local, network }

class ThemeProvider {
  static const defaultFontFamily = FontFamily.nunito;
  AppTheme _current = AppTheme.none;

  AppTheme get current => _current;

  ThemeProvider._privateConstructor();

  static final ThemeProvider instance = ThemeProvider._privateConstructor();

  late ThemeData _themeData;

  ThemeData get themeData => _themeData;

  late Color _primaryColor;
  late Color _secondaryColor;
  late Color _thirdColor;
  late Color _supportColor;
  late TextStyle _textStyleBold34;
  late TextStyle _textStyleBold32;
  late TextStyle _textStyleBold24;
  late TextStyle _textStyleBold20;
  late TextStyle _textStyleBold18;
  late TextStyle _textStyleBold16;
  late TextStyle _textStyleBold14;
  late TextStyle _textStyleBold12;
  late TextStyle _textStyleBold10;

  late TextStyle _textStyleMed18;
  late TextStyle _textStyleMed16;
  late TextStyle _textStyleMed14;
  late TextStyle _textStyleMed12;
  late TextStyle _textStyleMed10;
  late TextStyle _textStyleMed8;

  Future<void> initDefaultTheme({ThemeResponse? newTheme}) async {
    final theme = newTheme ?? ThemeResponse.defaultTheme();
    checkInit(
      forceNew: true,
      currentTheme: AppTheme.local,
      fontFamily: theme.font ?? defaultFontFamily,
      primaryColor: theme.color?.primaryColor != null
          ? HexColor.fromHex(theme.color!.primaryColor!)
          : primaryAppColor,
      secondaryColor: theme.color?.secondaryColor != null
          ? HexColor.fromHex(theme.color!.secondaryColor!)
          : secondaryAppColor,
      thirdColor: theme.color?.thirdColor != null
          ? HexColor.fromHex(theme.color!.thirdColor!)
          : thirdAppColor,
      supportColor: theme.color?.supportColor != null
          ? HexColor.fromHex(theme.color!.supportColor!)
          : thirdAppColor,
    );
    // _initResources();
  }

  ThemeProvider checkInit(
      {forceNew = false,
      AppTheme currentTheme = AppTheme.local,
      Color? primaryColor,
      Color? secondaryColor,
      Color? thirdColor,
      Color? supportColor,
      String? fontFamily = defaultFontFamily}) {
    if (forceNew || _current != currentTheme) {
      _themeData = _buildAppTheme(
          currentTheme: currentTheme,
          primaryColor: primaryColor,
          secondaryColor: secondaryColor,
          thirdColor: thirdColor,
          supportColor: supportColor,
          fontFamily: fontFamily);
    }

    return this;
  }

  void _initTextStyle(TextStyle baseTextStyle) {
    final baseTitleTextStyle =
        baseTextStyle.copyWith(fontWeight: FontWeight.w700);
    _textStyleBold34 = baseTitleTextStyle.copyWith(fontSize: 34);
    _textStyleBold32 = baseTitleTextStyle.copyWith(fontSize: 32);
    _textStyleBold24 = baseTitleTextStyle.copyWith(fontSize: 24);
    _textStyleBold20 = baseTitleTextStyle.copyWith(fontSize: 20);
    _textStyleBold18 = baseTitleTextStyle.copyWith(fontSize: 18);
    _textStyleBold16 = baseTitleTextStyle.copyWith(fontSize: 16);
    _textStyleBold14 = baseTitleTextStyle.copyWith(fontSize: 14);
    _textStyleBold12 = baseTitleTextStyle.copyWith(fontSize: 12);
    _textStyleBold10 = baseTitleTextStyle.copyWith(fontSize: 10);

    _textStyleMed18 = baseTextStyle.copyWith(fontSize: 18);
    _textStyleMed16 = baseTextStyle.copyWith(fontSize: 16);
    _textStyleMed14 = baseTextStyle.copyWith(fontSize: 14);
    _textStyleMed12 = baseTextStyle.copyWith(fontSize: 12);
    _textStyleMed10 = baseTextStyle.copyWith(fontSize: 10);
    _textStyleMed8 = baseTextStyle.copyWith(fontSize: 8);
  }

  TextStyle get textStyleBold34 => _textStyleBold34;

  TextStyle get textStyleBold32 => _textStyleBold32;

  TextStyle get textStyleBold24 => _textStyleBold24;

  TextStyle get textStyleBold20 => _textStyleBold20;

  TextStyle get textStyleBold18 => _textStyleBold18;

  TextStyle get textStyleBold16 => _textStyleBold16;

  TextStyle get textStyleBold14 => _textStyleBold14;

  TextStyle get textStyleBold12 => _textStyleBold12;

  TextStyle get textStyleBold10 => _textStyleBold10;

  TextStyle get textStyleMed16 => _textStyleMed16;

  TextStyle get textStyleMed18 => _textStyleMed18;

  TextStyle get textStyleMed14 => _textStyleMed14;

  TextStyle get textStyleMed12 => _textStyleMed12;

  TextStyle get textStyleMed10 => _textStyleMed10;

  TextStyle get textStyleMed8 => _textStyleMed8;

  Color get secondaryColor => _secondaryColor;
  Color get thirdColor => _thirdColor;

  Color get primaryColor => _primaryColor;

  Color get supportColor => _supportColor;

  // File get buttonBackground => _buttonBackground;

  // File get menuBackground => _menuBackground;

  ThemeData _buildAppTheme(
      {AppTheme currentTheme = AppTheme.local,
      Color? primaryColor,
      Color? secondaryColor,
      Color? thirdColor,
      Color? supportColor,
      String? fontFamily = defaultFontFamily}) {
    // _portraitModeOnly();
    _current = currentTheme;
    final base = ThemeData.light();
    final baseTextStyle = TextStyle(
        fontFamily: fontFamily,
        color: Colors.black,
        fontWeight: FontWeight.w500,
        package: packageName);
    _initTextStyle(baseTextStyle);
    //https://stackoverflow.com/questions/61813780/failed-assertion-line-24-pos-15-color-null-color-alpha-0xff-is-not
    _primaryColor = (primaryColor ?? primaryAppColor);
    _secondaryColor = secondaryColor ?? secondaryAppColor;
    _thirdColor = thirdColor ?? thirdAppColor;
    _supportColor = supportColor ?? supportAppColor;

    const overlay = SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark, // status bar icons' color
        systemNavigationBarIconBrightness: Brightness.dark);

    if (Platform.isAndroid) {
      SystemChrome.setSystemUIOverlayStyle(overlay);
    }

    return base.copyWith(
      // Define the default brightness and colors.
      // brightness: Brightness.dark,
      primaryColor: _primaryColor,
      scaffoldBackgroundColor: Colors.white,
      // Define the default font family.
      // fontFamily: 'Georgia',
      // Define the default `TextTheme`. Use this to specify the default
      // text styling for headlines, titles, bodies of text, and more.
      textTheme: base.textTheme.copyWith(
        displayLarge: textStyleBold32,
        displayMedium: textStyleBold24,
        displaySmall: textStyleBold18,
        headlineMedium: textStyleBold18,
        headlineSmall: textStyleBold18,
        titleLarge: textStyleBold16,
        titleMedium: textStyleMed16,
        titleSmall: textStyleMed14,
        bodyLarge: textStyleMed16,
        bodyMedium: textStyleMed14,
        bodySmall: textStyleMed12,
        labelLarge: textStyleMed14,
        labelSmall: textStyleMed12,
      ),
      textSelectionTheme: base.textSelectionTheme.copyWith(
        cursorColor: Colors.black,
        selectionColor: Color.lerp(_primaryColor, Colors.white, 0.25),
        selectionHandleColor: _secondaryColor,
      ),
      buttonTheme: base.buttonTheme.copyWith(
        buttonColor: _secondaryColor,
        textTheme: ButtonTextTheme.primary,
      ),
      appBarTheme: base.appBarTheme.copyWith(
        backgroundColor: _primaryColor,
        toolbarTextStyle: textStyleBold18,
        systemOverlayStyle: overlay,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      }),
      // extensions: [
      //   CustomColorsTheme(
      //     colorLabelColor: Colors.black,
      //     bottomNavigationBarBackgroundColor: Colors.black,
      //     activeNavigationBarColor: Colors.black,
      //     notActiveNavigationBarColor: Colors.white,
      //     shadowNavigationBarColor: Colors.black,
      //   )
      // ],
      // floatingActionButtonTheme: const FloatingActionButtonThemeData(
      //   backgroundColor: Colors.transparent,
      // ),
      dividerColor: Colors.transparent,
      colorScheme: ColorScheme.fromSwatch(
        primarySwatch:
            MaterialColor(_primaryColor.value, getSwatch(_primaryColor)),
      ).copyWith(
        secondary: _secondaryColor,
      ),
    );
  }

  /// blocks rotation; sets orientation to: portrait
  /// https://stackoverflow.com/a/55304877
  void _portraitModeOnly() {
    debugPrint("SET PORTRAIT ONLY MODE");
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  void _initResources() async {
    // final appDocumentsDirectory = await getApplicationDocumentsDirectory();
    // final platform = UniversalPlatform.isAndroid ? 'android' : 'ios';
    // _buttonBackground = File(
    //     '${appDocumentsDirectory.path}/resources/background/$platform/button_background.png');
    // _menuBackground = File(
    //     '${appDocumentsDirectory.path}/resources/background/$platform/menu_background.png');
  }
}

@immutable
class CustomColorsTheme extends ThemeExtension<CustomColorsTheme> {
  const CustomColorsTheme({
    required this.bottomNavigationBarBackgroundColor,
    required this.colorLabelColor,
    required this.activeNavigationBarColor,
    required this.notActiveNavigationBarColor,
    required this.shadowNavigationBarColor,
  });

  final Color bottomNavigationBarBackgroundColor;
  final Color colorLabelColor;
  final Color activeNavigationBarColor;
  final Color notActiveNavigationBarColor;
  final Color shadowNavigationBarColor;

  @override
  CustomColorsTheme copyWith({
    Color? bottomNavigationBarBackgroundColor,
    Color? colorLabelColor,
    Color? activeNavigationBarColor,
    Color? notActiveNavigationBarColor,
    Color? shadowNavigationBarColor,
  }) {
    return CustomColorsTheme(
      bottomNavigationBarBackgroundColor: bottomNavigationBarBackgroundColor ??
          this.bottomNavigationBarBackgroundColor,
      colorLabelColor: colorLabelColor ?? this.colorLabelColor,
      activeNavigationBarColor:
          activeNavigationBarColor ?? this.activeNavigationBarColor,
      notActiveNavigationBarColor:
          notActiveNavigationBarColor ?? this.notActiveNavigationBarColor,
      shadowNavigationBarColor:
          shadowNavigationBarColor ?? this.shadowNavigationBarColor,
    );
  }

  @override
  CustomColorsTheme lerp(
    ThemeExtension<CustomColorsTheme>? other,
    double t,
  ) {
    if (other is! CustomColorsTheme) {
      return this;
    }
    return CustomColorsTheme(
      bottomNavigationBarBackgroundColor: Color.lerp(
              bottomNavigationBarBackgroundColor,
              other.bottomNavigationBarBackgroundColor,
              t) ??
          bottomNavigationBarBackgroundColor,
      colorLabelColor: Color.lerp(colorLabelColor, other.colorLabelColor, t) ??
          colorLabelColor,
      activeNavigationBarColor: Color.lerp(
              activeNavigationBarColor, other.activeNavigationBarColor, t) ??
          activeNavigationBarColor,
      notActiveNavigationBarColor: Color.lerp(notActiveNavigationBarColor,
              other.notActiveNavigationBarColor, t) ??
          notActiveNavigationBarColor,
      shadowNavigationBarColor: Color.lerp(
              shadowNavigationBarColor, other.shadowNavigationBarColor, t) ??
          shadowNavigationBarColor,
    );
  }
}
