import 'package:flutter/material.dart';

import 'app_colors.dart';

const textStyleRobotoBold = TextStyle(
  fontFamily: "Roboto",
  fontWeight: FontWeight.w700,
);

const textStyleRubikMoon = TextStyle(
  fontFamily: "RubikMoon",
);

const textStyleRobotoMedium = TextStyle(
  fontFamily: "Roboto",
  fontWeight: FontWeight.w500,
);

const textStyleRobotoRegular = TextStyle(
  fontFamily: "Roboto",
);

const textStyleRobotoLight = TextStyle(
  fontFamily: "Roboto",
  fontWeight: FontWeight.w300,
);

const textStyleMontserratBold = TextStyle(
  fontFamily: "Montserrat",
  fontWeight: FontWeight.w700,
);

const textStyleMontserratMedium = TextStyle(
  fontFamily: "Montserrat",
  fontWeight: FontWeight.w500,
);

const textStyleMontserratRegular = TextStyle(
  fontFamily: "Montserrat",
);

const textStyleMontserratLight = TextStyle(
  fontFamily: "Montserrat",
  fontWeight: FontWeight.w300,
);

final itemCardStyle = BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(10),
  boxShadow: [
    // ignore: prefer_const_constructors
    BoxShadow(
      color: AppColors.grayLight,
      offset: const Offset(2, 2),
      blurRadius: 10,
      spreadRadius: 0,
    ),
    // ignore: prefer_const_constructors
    BoxShadow(
      color: AppColors.grayLight.withAlpha(100),
      offset: const Offset(-2, -2),
      blurRadius: 10,
      spreadRadius: 0,
    )
  ],
);

final itemRedCardStyle = BoxDecoration(
  color: Colors.red.shade700,
  borderRadius: BorderRadius.circular(10),
  boxShadow: [
    // ignore: prefer_const_constructors
    BoxShadow(
      color: AppColors.grayLight,
      offset: const Offset(2, 2),
      blurRadius: 10,
      spreadRadius: 0,
    ),
    // ignore: prefer_const_constructors
    BoxShadow(
      color: AppColors.grayLight.withAlpha(100),
      offset: const Offset(-2, -2),
      blurRadius: 10,
      spreadRadius: 0,
    )
  ],
);
