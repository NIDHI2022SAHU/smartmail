import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/styles.dart';
import '../controllers/login_controller.dart';
import '../utilities/parent_widget.dart';
import '../utilities/size_config.dart';
import '../utilities/ui_animator_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final loginController = context.read<LoginController>();
    return ParentWidget(
      childWidget: GestureDetector(
        onTap: () {
          loginController.hideKeyBoard();
        },
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          body: SingleChildScrollView(
            child: Stack(
              clipBehavior: Clip.antiAlias,
              children: [
                Container(
                  width: double.maxFinite,
                  // height: SizeConfig.screenHeight,
                ),
                Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(SizeConfig.textMultiplier * 4),
                      child: Column(
                        children: [
                          SizedBox(
                            height: SizeConfig.heightMultiplier * 3,
                          ),
                          Align(
                            alignment: Alignment.topLeft,
                            child: UIAnimaterWidget(
                              animationDirection: AnimationDirection.TOP,
                              delayBegin: 0.150,
                              child: Text(
                                "WELCOME BACK ",
                                style: TextStyle(
                                  fontSize: SizeConfig.textMultiplier * 3.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.topLeft,
                            child: UIAnimaterWidget(
                              animationDirection: AnimationDirection.TOP,
                              delayBegin: 0.150,
                              child: Consumer<LoginController>(
                                  builder: (context, model, child) {
                                    return Text("WELCOME",
                                      style: textStyleMontserratRegular
                                          .copyWith(
                                        fontSize: SizeConfig.textMultiplier *
                                            1.6,
                                        color: Colors.black,
                                      ),
                                    );
                                  }),
                            ),
                          ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier * 7,
                          ),
                          // SizedBox(
                          //   width: SizeConfig.widthMultiplier * 45,
                          //   height: SizeConfig.widthMultiplier * 45,
                          //   child: LottieBuilder.asset(ANM_LOGIN),
                          // ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier * 2,
                          ),
                          // Consumer<LoginController>(
                          //   builder: (context, model, child) {
                          //     return model.loginChoiceValue == RG_VALUE_MOBILE
                          //         ? _buildMobileInput(loginController)
                          //         : EmptyView();
                          //   },
                          // ),
                          // Consumer<LoginController>(
                          //   builder: (context, model, child) {
                          //     return model.loginChoiceValue ==
                          //             RG_VALUE_USER_NAME
                          //         ? UIAnimaterWidget(
                          //             delayBegin: 0.350,
                          //             animationDirection:
                          //                 AnimationDirection.RIGHT,
                          //             child: Column(
                          //               children: [
                          //                 _buildUsernameInput(loginController),
                          //                 SizedBox(
                          //                   height:
                          //                       SizeConfig.heightMultiplier *
                          //                           1.2,
                          //                 ),
                          //                 _buildPasswordInput(),
                          //               ],
                          //             ),
                          //           )
                          //         : EmptyView();
                          //   },
                          // ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier * 0.8,
                          ),
                          // UIAnimaterWidget(
                          //   delayBegin: 0.350,
                          //   animationDirection: AnimationDirection.RIGHT,
                          //   child: _buildLoginChoice(),
                          // ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier * 2,
                          ),
                          // UIAnimaterWidget(
                          //   delayBegin: 0.450,
                          //   animationDirection: AnimationDirection.RIGHT,
                          //   child: _buildLoginButton(),
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}