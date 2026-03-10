// ignore_for_file: unused_local_variable
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/strings.dart';
import '../constants/styles.dart';
import '../controllers/splash_controller.dart';
import '../utilities/parent_widget.dart';
import '../utilities/size_config.dart';
import '../utilities/ui_animator_widget.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final splashController = context.read<SplashController>();
    return ParentWidget(
      childWidget: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: SizeConfig.heightMultiplier * 7,
              ),
              UIAnimaterWidget(
                child: Text(
                  "APP name",
                  style: textStyleMontserratBold.copyWith(
                    fontSize: SizeConfig.textMultiplier * 2.8,
                  ),
                ),
              ),
              const Spacer(),
              // SizedBox(
              //   width: SizeConfig.widthMultiplier * 80,
              //   height: SizeConfig.widthMultiplier * 80,
              //   child: LottieBuilder.asset(ANM_INSPECTION_2),
              // ),
              const Spacer(),
              SizedBox(
                height: SizeConfig.heightMultiplier * 4,
              ),
              UIAnimaterWidget(
                child: Text(
                  "WORK",
                  style: textStyleRobotoMedium.copyWith(
                    fontSize: SizeConfig.textMultiplier * 1.4,
                  ),
                ),
              ),
              UIAnimaterWidget(
                child: Consumer<SplashController>(
                    builder: (context, model, child) {
                  return Text(
                    "$LABLE_VERSION : ${model.appVersion}",
                    style: textStyleRobotoMedium.copyWith(
                      fontSize: SizeConfig.textMultiplier * 1.4,
                    ),
                  );
                }),
              ),
              SizedBox(
                height: SizeConfig.heightMultiplier * 3.5,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
