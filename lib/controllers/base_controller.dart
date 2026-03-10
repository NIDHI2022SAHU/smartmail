import 'dart:async';
import 'package:flutter/material.dart';
import 'package:safe_device/safe_device.dart';
import '../constants/styles.dart';
import '../environment/base_config.dart';
import '../environment/environment.dart';
import '../navigations/navigation.dart';
import '../utilities/dialog_helper.dart';
import '../utilities/empty_view.dart';
import '../utilities/logger.dart';

class BaseController extends ChangeNotifier {
  @override
  void dispose() {
    super.dispose();
    Logger.doLog("BaseController : dispose");
  }

  Future<bool> isRooted() async {
    if (Environment().config is DevConfig) {
      return false;
    }
    bool isJailBroken = await SafeDevice.isJailBroken;
    Logger.doLog("isJailBroken $isJailBroken");
    if (isJailBroken) {
      return true;
    }

    bool isRealDevice = await SafeDevice.isRealDevice;
    Logger.doLog("isRealDevice $isRealDevice");
    if (!isRealDevice) {
      return true;
    }
    return false;
  }

  Future<T?> pushNamedNavigation<T extends Object?>(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.pushNamed(
      context,
      routeName,
      arguments: arguments,
    );
  }

  Future<T?> pushNamedRemoveNavigation<T extends Object?>(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.pushNamedAndRemoveUntil(
      context,
      routeName,
      (Route<dynamic> route) => false,
      arguments: arguments,
    );
  }

  void hideKeyBoard() {
    Logger.doLog("hideKeyBoard");
    try {
      FocusManager.instance.primaryFocus?.unfocus();
    } catch (e) {
      Logger.doLog(e.toString());
    }
  }

  showLoader([String msg = "Loading.."]) {
    DialogHelper.showLoader(msg);
  }

  hideLoader() {
    DialogHelper.hideLoader();
  }

  void showAlertDialog({
    String? title,
    required String content,
    bool barrierDismissible = false,
    String? okText,
    String? cancelText,
    bool showCancel = false,
    VoidCallback? onOkTap,
    VoidCallback? onCancelTap,
  }) {
    if (okText != null) {
      okText = okText.toUpperCase();
    }
    if (cancelText != null) {
      cancelText = cancelText.toUpperCase();
    }
    showDialog(
      barrierDismissible: barrierDismissible,
      context: AppNavigation.navKey.currentContext!,
      builder: ((context) {
        return PopScope(
          canPop: barrierDismissible,
          child: AlertDialog(
            title: Text(
              title ?? "Oops.!",
              style: textStyleRobotoMedium.copyWith(),
            ),
            content: Text(
              content,
              style: textStyleMontserratRegular.copyWith(),
            ),
            actions: [
              showCancel
                  ? TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        if (onCancelTap != null) {
                          onCancelTap();
                        }
                      },
                      child: Text(
                        cancelText ?? "Cancel".toUpperCase(),
                        style: textStyleMontserratRegular.copyWith(),
                      ),
                    )
                  : EmptyView(),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  if (onOkTap != null) {
                    onOkTap();
                  }
                },
                child: Text(
                  okText ?? "Okay".toUpperCase(),
                  style: textStyleMontserratBold.copyWith(),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  void doLogout(bool isForcedLogout) async {
    unawaited(pushNamedRemoveNavigation(
      AppNavigation.navKey.currentContext!,
      AppNavigation.loginRoute,
    ));
  }
}
