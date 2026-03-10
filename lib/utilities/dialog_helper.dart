// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:smartmail/utilities/size_config.dart';

import '../constants/strings.dart';
import '../constants/styles.dart';
import '../navigations/navigation.dart';
import 'logger.dart';

enum SnackBarType { NEGATIVE, ALERT, POSITIVE }

class DialogHelper {
  static bool isLoaderVisible = false;

  static void showSnackBar({
    SnackBarType snackBarType = SnackBarType.ALERT,
    required String msg,
  }) {
    var color = Colors.amber;
    switch (snackBarType) {
      case SnackBarType.ALERT:
        color = Colors.amber;

        break;
      case SnackBarType.NEGATIVE:
        color = Colors.red;

        break;
      case SnackBarType.POSITIVE:
        color = Colors.green;

        break;
      default:
    }

    final snackBar = SnackBar(
      clipBehavior: Clip.antiAlias,
      backgroundColor: Colors.transparent,
      padding: EdgeInsets.zero,
      behavior: SnackBarBehavior.floating,
      dismissDirection: DismissDirection.horizontal,
      elevation: 0,
      shape: Border.all(
        width: 0,
        style: BorderStyle.none,
      ),

      content: Container(
        clipBehavior: Clip.antiAlias,
        // color: Colors.black54,
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(3),
        ),
        child: Stack(
          clipBehavior: Clip.antiAlias,
          children: [
            Positioned(
              top: 0,
              bottom: 0,
              child: Container(
                width: SizeConfig.widthMultiplier * 2,
                color: color,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.widthMultiplier * 3,
                vertical: SizeConfig.widthMultiplier * 3,
              ),
              child: Text(msg),
            ),
          ],
        ),
      ),
      // action: SnackBarAction(
      //   label: 'Action',
      //   onPressed: () {},
      // ),
    );

    ScaffoldMessenger.of(AppNavigation.navKey.currentContext!)
        .removeCurrentSnackBar();
    ScaffoldMessenger.of(AppNavigation.navKey.currentContext!)
        .showSnackBar(snackBar);
  }

  static void showToast(String msg) {
    Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      // backgroundColor: Colors.red,
      // textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  static void showLoader([String msg = "Loading.."]) {
    Logger.doLog("QRScannerController showLoader $msg");
    if (isLoaderVisible) {
      return;
    }

    showDialog(
      context: AppNavigation.navKey.currentContext!,
      barrierDismissible: false,
      useSafeArea: true,
      builder: ((context) {
        isLoaderVisible = true;
        return WillPopScope(
          onWillPop: () async => false,
          child: Center(
            // backgroundColor: Colors.transparent,
            child: Material(
              color: Colors.transparent,
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(),
                    // Lottie.asset(
                    //   "assets/loaders/loader.json",
                    //   width: SizeConfig.widthMultiplier * 20,
                    // ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      msg,
                      style: textStyleMontserratMedium.copyWith(
                        fontSize: SizeConfig.textMultiplier * 2,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    ).then((value) {
      Logger.doLog("showLoader then");
      // isLoaderVisible = false;
    });
  }

  static void hideLoader() {
    Logger.doLog("QRScannerController hideLoader");
    // Logger.doLog(
    // "hideLoader _isThereCurrentDialogShowing ${_isThereCurrentDialogShowing(AppNavigation.navKey.currentContext!)}");
    if (isLoaderVisible) {
      isLoaderVisible = false;
      Navigator.of(AppNavigation.navKey.currentContext!).pop();
    }
  }

  // static _isThereCurrentDialogShowing(BuildContext context) =>
  // ModalRoute.of(context)?.isCurrent != true;
  static void showAlertDialog() {
    showDialog(
      context: AppNavigation.navKey.currentContext!,
      barrierDismissible: false,
      useSafeArea: true,
      builder: ((context) {
        isLoaderVisible = true;
        return WillPopScope(
          onWillPop: () async => false,
          child: Center(
            // backgroundColor: Colors.transparent,
            child: Material(
              color: Colors.transparent,
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      "msg",
                      style: textStyleMontserratMedium.copyWith(
                        fontSize: SizeConfig.textMultiplier * 2,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    ).then((value) {
      Logger.doLog("showLoader then");
      isLoaderVisible = false;
    });
  }
  static datePickerDialog(BuildContext context, DateTime initialDate,
      DateTime firstDate, DateTime lastDate) {
    return showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      cancelText: txtClose,
      confirmText: txtOk,
    );
  }

  static timePickerDialog(BuildContext context) {
    return showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
  }
}
