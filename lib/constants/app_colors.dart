import 'package:flutter/material.dart';
import 'package:smartmail/constants/styles.dart';

import '../utilities/size_config.dart';

class AppColors {
  static const MaterialColor primarySwatch = Colors.red;

  static const Color primaryColor = Color(0xFFD52A1D);
  static const Color primaryColorTrans = Color(0x80D1262D);

  static const Color primaryDarkColor = Color(0x80800000);
  static const Color shareBorder = Color(0xFFFFCCDF);
  static const Color deleteBorder = Color(0xFFFEDCDC);
  static const Color updateBorder = Color(0xFFFCDCF3);
  static const Color payoutBorder = Color(0xFFD2EDFC);
  static const Color appBackgroundColor = Color(0xFFF7F8FC);
  static const Color dropShadowColor = Color(0x0A4D7EDD);
  static const Color textColor = Color(0xFF315C62);
  static const Color textRedColor = Color(0xFFD42A1D);
  static const Color grayIconBackgroundColor = Color(0x80EDEDED);
  static const Color drawerTextColor = Color(0xFF3C4043);

  static const Color redDull = Color(0xFFFF767B);
  static const Color grayOr = Color(0xFFD7D7D7);
  static const Color grayPicBg = Color(0xFFE5E5E5);
  static const Color grayDark = Color(0xFF9D9898);
  static const Color grayLight = Color(0xFFE5E5E5);
  static const Color graySwitchBgColor = Color(0xFFCCD2DB);
  static const Color inputTextColor = Color(0xFF747688);
  static const Color buttonSecondaryColor = Color(0xFF861A54);
  static const Color orangeColor = Color(0xFFf47732);
  static const Color greenColor = Color(0xFF14942c);
  static const Color grayColor = Color(0xFF9d9d9d);
  static const Color tabBorderAndTextColor = Color(0xFF458088);
  static const Color senderCardBgColor = Color(0x80E6E8F4);
  static const Color receiverCardBgColor = Color(0xFFFBE8E5);
  static const Color inActiveTabColor = Color(0xFF4E868E);
  static const Color assessmentLabelTextColor = Color(0xFF6D8196);
  static const Color editableFieldBgColor = Color(0xFFF9F3F3);
  static const Color addOnPartTypeBgColor = Color.fromRGBO(212, 42, 29, 0.03);

  //Dashboard claim Types Legend Colors
  static const Color dashboardStatusDarkGrey = Color(0xFF989898);
  static const Color dashboardStatusGreen = Color(0xFF00cc00);
  static const Color dashboardStatusDarkPink = Color(0xFFcc00cc);
  static const Color dashboardStatusYellowPink = Color(0xFFffc000);
  static const Color dashboardStatusBlue = Color(0xFF0000ff);
  static const Color floatingTextColor = Color(0x80001E41);
  static const Color floatingTextColor100 = Color(0xFF001E41);
  static const Color floatingTextColor65 = Color(0xA6001E41);
  static const Color borderColor = Color(0x597B8B9F);

  static const Color svgIconColor = Color(0xFF5F6367);
  static const Color drawerSelectedColor = Color(0xFFFEF8F8);
  static const Color drawerUnselectedColor = Color(0x40EBEBEB);
}

class AppTheme {
  static final appTheme = ThemeData(
    splashFactory: NoSplash.splashFactory,
    primaryColor: AppColors.primaryColor,
    primaryColorDark: AppColors.primaryDarkColor,
    scaffoldBackgroundColor: AppColors.appBackgroundColor,
    colorScheme: ColorScheme.fromSwatch().copyWith(
      // seedColor: AppColors.primaryColor,
      secondary: AppColors.grayDark,
      primary: AppColors.primaryColor,
    ),
    actionIconTheme: ActionIconThemeData(
      backButtonIconBuilder: (context) => Icon(
        Icons.arrow_back_ios,
        color: Colors.white,
        size: SizeConfig.imageSizeMultiplier * 8,
      ),
    ),
    tabBarTheme: TabBarTheme(
      overlayColor: MaterialStateProperty.resolveWith<Color?>(
            (Set<MaterialState> states) {
          if (states.contains(MaterialState.pressed)) {
            return Colors.transparent;
          }
          return null;
        },
      ),
      labelColor: Colors.black,
      unselectedLabelColor: AppColors.grayDark,
    ),
    fontFamily: "Roboto",
    buttonTheme: const ButtonThemeData(
      buttonColor: AppColors.primaryColor,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all(AppColors.primaryColor),
      ),
    ),
    splashColor: AppColors.primaryColor,
    // scaffoldBackgroundColor: Colors.white,
    focusColor: AppColors.primaryColor,
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: textStyleRobotoRegular.copyWith(
        color: AppColors.grayDark,
        fontSize: SizeConfig.textMultiplier * 2,
      ),
      floatingLabelStyle: textStyleRobotoRegular.copyWith(
        color: AppColors.primaryColor,
        fontSize: SizeConfig.textMultiplier * 2,
      ),
      enabledBorder: UnderlineInputBorder(
        borderSide: BorderSide(
          color: Colors.black,
          width: SizeConfig.widthMultiplier * 0.3,
        ),
      ),
      contentPadding: const EdgeInsets.only(top: 0.0, bottom: 0.0),
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      foregroundColor: Colors.white,
      backgroundColor: AppColors.primaryColor,
      titleTextStyle: textStyleRobotoBold.copyWith(
        color: Colors.white,
        fontSize: SizeConfig.textMultiplier * 2.2,
      ),
    ),
    dialogBackgroundColor: Colors.white,
  );
}
