import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:pinput/pinput.dart';
import 'package:smartmail/networking/api_urls.dart';
import '../constants/app_colors.dart';
import '../constants/strings.dart';
import '../constants/styles.dart';
import '../navigations/navigation.dart';
import '../networking/network_manager_generic.dart';
import '../networking/network_states.dart';
import '../utilities/auth_button.dart';
import '../utilities/dialog_helper.dart';
import '../utilities/helper.dart';
import '../utilities/logger.dart';
import '../utilities/secure_data.dart';
import '../utilities/size_config.dart';
import 'base_controller.dart';

class LoginController extends BaseController implements NetworkStates {
  bool isLoading = false;
  late TextEditingController textEditingControllerMobile;
  late TextEditingController textEditingControllerUsername;
  late TextEditingController textEditingControllerPassword;
  late NetworkManagerGeneric _networkManagerGeneric;

  LoginController(
    Object? arguments,
  ) {
    Logger.doLog("LoginController : initState LoginController");
    if (arguments != null) {
      final argumentIn = arguments as String;
      Logger.doLog("LoginController : argumentIn $argumentIn");
    }
    initState();
  }

  @override
  void dispose() {
    textEditingControllerMobile.dispose();
    textEditingControllerUsername.dispose();
    textEditingControllerPassword.dispose();
    super.dispose();
    Logger.doLog("LoginController : dispose");
  }

  void initState() async {
    Logger.doLog("LoginController : initState");
    _networkManagerGeneric = NetworkManagerGeneric(this);
    textEditingControllerMobile = TextEditingController();
    textEditingControllerUsername = TextEditingController();
    textEditingControllerPassword = TextEditingController();
  }


  void doLogin() async {
    Logger.doLog("LoginController : doLogin");
    final encryptDataNew = await SecureData.encryptDataNew("Hdfc@123");
    Logger.doLog("encryptDataNew $encryptDataNew");
    if (validateLogin()) {
      callLoginAPI();
    }
  }

  bool validateLogin() {
    final mobileNumber = textEditingControllerMobile.text.toString();
    final userName = textEditingControllerUsername.text.toString();
    final password = textEditingControllerPassword.text.toString();
    //validate

    return true;
  }


  void showOTPBottomSheet(
    String mobileNumber,
    String jobId,
  ) {
    TextEditingController textEditingControllerPin = TextEditingController();
    showModalBottomSheet(
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      context: AppNavigation.navKey.currentContext!,
      builder: (context) {
        return Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: SingleChildScrollView(
            child: Column(
              // mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: SizeConfig.heightMultiplier * 2,
                ),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    TITLE_ENTER_OTP,
                    style: TextStyle(
                      fontSize: SizeConfig.textMultiplier * 2.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(
                  height: SizeConfig.heightMultiplier * 3,
                ),
                SizedBox(
                  width: SizeConfig.widthMultiplier * 35,
                  height: SizeConfig.widthMultiplier * 35,
                  child: LottieBuilder.asset(ANM_OTP),
                ),
                SizedBox(
                  height: SizeConfig.heightMultiplier * 2,
                ),
                Pinput(
                  controller: textEditingControllerPin,
                  obscureText: true,
                  obscuringCharacter: "*",
                  length: 6,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  defaultPinTheme: PinTheme(
                    margin: EdgeInsets.all(SizeConfig.widthMultiplier * 1.2),
                    width: SizeConfig.widthMultiplier * 12,
                    height: SizeConfig.widthMultiplier * 12,
                    textStyle: textStyleMontserratLight.copyWith(
                      fontSize: SizeConfig.textMultiplier * 3.5,
                      color: Colors.black,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.brown[50],
                      border: Border.all(color: AppColors.primaryColor),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onCompleted: (pin) {
                    Logger.doLog("Entered Pin $pin");
                  },
                ),
                SizedBox(
                  height: SizeConfig.heightMultiplier * 2,
                ),
                AuthButton(
                  isLoading: false,
                  onTap: () async {
                    final pin = textEditingControllerPin.text.toString().trim();
                    if (pin.length != 6) {
                      DialogHelper.showToast("Enter 6 Digit OTP");
                      return;
                    }
                    callVerifyOTPAPI(
                      mobileNumber,
                      pin,
                      jobId,
                    );
                  },
                  title: "VERIFY OTP",
                  width: SizeConfig.widthMultiplier * 50,
                ),
                SizedBox(
                  height: SizeConfig.heightMultiplier * 3,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<String> getEncryptedDeviceId() async {
    var deviceInfo = await Helper.getDeviceInfo();
    return await SecureData.encryptDataNew(
        deviceInfo[txtDeviceId] ?? KEY_EMPTY);
  }

  Future<String> getEncryptedPlatform() async {
    return await SecureData.encryptDataNew(
        Platform.isAndroid ? PLATFORM_ANDROID.toUpperCase() : PLATFORM_IOS);
  }

  void callLoginAPI() async {
    final userName = textEditingControllerUsername.text.toString().trim();
    final password = textEditingControllerPassword.text.toString().trim();
    final passwordEncy = await SecureData.encryptDataNew(password);

  }

  void callVerifyOTPAPI(
    String mobileNumber,
    String OTP,
    String jobId,
  ) async {

  }

  @override
  void onBeforeLoad(ApiReturnType apiReturnType) {
    // TODO: implement onBeforeLoad
  }

  @override
  void onErrorBloc(ApiReturnType apiReturnType, String errorMsg) {
    // TODO: implement onErrorBloc
  }

  @override
  void onSucess(ApiReturnType apiReturnType, jsonResponse) {
    // TODO: implement onSucess
  }

}
