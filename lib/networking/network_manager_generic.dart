// ignore_for_file: constant_identifier_names

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../constants/strings.dart';
import '../constants/styles.dart';
import '../controllers/base_controller.dart';
import '../navigations/navigation.dart';
import '../sessionmanager/session_manager.dart';
import '../utilities/helper.dart';
import '../utilities/logger.dart';
import '../utilities/userExperiorHelper.dart';
import 'api_urls.dart';
import 'network_exception.dart';
import 'network_states.dart';

class NetworkManagerGeneric extends BaseController {
  final NetworkStates networkStates;

  static const int TIME_OUT_DURATION = 30;
  static const KEY_STATUS_CODE = "statusCode";
  static const KEY_MESSAGE = "message";

  dynamic headers = {
    "Content-Type": "application/json",
    // "Authorization": "Bearer ${SessionManager.getValue(sKeyAuthToken)}",
    // "Authorization": "Bearer ",
    // "platform": "Helper.getPlatform()"
    // "platform": Helper.getPlatform()
  };

  // String token = SessionManager.getValue(sKeyAuthToken);

  NetworkManagerGeneric(this.networkStates);

  getCall(ApiReturnType apiReturnType, String url) async {
    var uri = Uri.parse(url);
    Logger.doLog("getCall API $url");
    networkStates.onBeforeLoad(apiReturnType);
    Logger.doLog("GET CALL : URL $url");
    try {
      final token = await SessionManager.getString(PREF_KEY_ACCESS_TOKEN);
      if (!Helper.isStringNull(token)) {
        headers["Authorization"] = "Bearer $token";
        Logger.doLog("postCall headers $headers");
      }
      var response = await http.get(uri, headers: headers).timeout(
            const Duration(
              seconds: TIME_OUT_DURATION,
            ),
          );
      Logger.doLog("GET CALL : Res ${response.body}");
      networkStates.onSucess(apiReturnType, _processResponse(response));
    } on SocketException {
      networkStates.onErrorBloc(
          apiReturnType, "Connection Timeout or No Internet Connection..!");
    } on TimeoutException {
      networkStates.onErrorBloc(
          apiReturnType, "Connection Timeout. Please Try Late..!");
    } catch (error) {
      if (error is FetchDataException) {
        Logger.doLog("FetchDataException ${error.message}");
        networkStates.onErrorBloc(apiReturnType, error.message);
      } else if (error is BadRequestException) {
        Logger.doLog("FetchDataException ${error.message}");
        networkStates.onErrorBloc(apiReturnType, error.message);
      } else if (error is UnAuthorizedException) {
        Logger.doLog("FetchDataException ${error.message}");
        showLogoutDialog(content: error.message, btnText: "Login");
        // networkStates.onError(apiReturnType, error.message);
      } else {
        networkStates.onErrorBloc(apiReturnType, "Something went wrong..!");
      }
    }
  }

  postCall(ApiReturnType apiReturnType, String url, dynamic reqBody) async {
    var uri = Uri.parse(url);
    var payload = json.encode(reqBody);
    Logger.doLog("postCall API $url");
    Logger.doLog("postCall $payload");
    networkStates.onBeforeLoad(apiReturnType);

    UserExperiorHelper.userExperiorLogMessage(
        " Start API CAll: $apiReturnType");
    UserExperiorHelper.userExperiorLogMessage(" Start API CAll URL: $url");
    UserExperiorHelper.userExperiorLogMessage(
        " Request for $apiReturnType: $payload");

    try {
      final token = await SessionManager.getString(PREF_KEY_ACCESS_TOKEN);
      if (!Helper.isStringNull(token)) {
        headers["Authorization"] = "Bearer $token";
        Logger.doLog("postCall headers $headers");
      }

      var response = await http.post(uri, headers: headers, body: payload);
      Logger.doLog("Res ${response.body}");
      UserExperiorHelper.userExperiorLogMessage(
          "Response For $apiReturnType: ${response.body}");
      // Logger.doLog(_processResponse(response));
      networkStates.onSucess(apiReturnType, _processResponse(response));
    } on SocketException {
      networkStates.onErrorBloc(
          apiReturnType, "Connection Timeout or No Internet Connection..!");
    } on TimeoutException {
      networkStates.onErrorBloc(
          apiReturnType, "Connection Timeout. Please Try Late..!");
    } catch (error) {
      Logger.doLog("Catch ${error.toString()}");
      if (error is FetchDataException) {
        Logger.doLog("FetchDataException ${error.message}");
        networkStates.onErrorBloc(apiReturnType, error.message);
      } else if (error is BadRequestException) {
        Logger.doLog("BadRequestException ${error.message}");
        networkStates.onErrorBloc(apiReturnType, error.message);
      } else if (error is UnAuthorizedException) {
        Logger.doLog("UnAuthorizedException ${error.message}");
        showLogoutDialog(content: error.message, btnText: "Login");
      } else {
        networkStates.onErrorBloc(apiReturnType, "Something went wrong..!");
      }
    }
  }

  multipartCall(
    ApiReturnType apiReturnType,
    String url,
    http.MultipartFile image,
    Map<String, String> otherData,
  ) async {
    var uri = Uri.parse(url);
    Logger.doLog("multipartCall API $url");
    // var payload = json.encode(reqBody);
    Logger.doLog("multipartCall ${otherData.toString()}");
    Logger.doLog("multipartCall ${image.filename}");
    Logger.doLog("multipartCall ${image.length}");
    networkStates.onBeforeLoad(apiReturnType);

    try {
      final token = await SessionManager.getString(PREF_KEY_ACCESS_TOKEN);
      if (!Helper.isStringNull(token)) {
        headers["Authorization"] = "Bearer $token";
        Logger.doLog("postCall headers $headers");
      }
      var req = http.MultipartRequest('POST', uri);
      req.fields.addAll(otherData);
      req.files.add(image);
      req.headers.addAll(headers);
      final responseStream = await req.send();
      final response = await http.Response.fromStream(responseStream);
      Logger.doLog("Res ${response.body}");
      // Logger.doLog(_processResponse(response));
      networkStates.onSucess(apiReturnType, _processResponse(response));
    } on SocketException {
      networkStates.onErrorBloc(
          apiReturnType, "Connection Timeout or No Internet Connection..!");
    } on TimeoutException {
      networkStates.onErrorBloc(
          apiReturnType, "Connection Timeout. Please Try Late..!");
    } catch (error) {
      Logger.doLog("Catch ${error.toString()}");
      if (error is FetchDataException) {
        Logger.doLog("FetchDataException ${error.message}");
        networkStates.onErrorBloc(apiReturnType, error.message);
      } else if (error is BadRequestException) {
        Logger.doLog("FetchDataException ${error.message}");
        networkStates.onErrorBloc(apiReturnType, error.message);
      } else if (error is UnAuthorizedException) {
        Logger.doLog("FetchDataException ${error.message}");
        showLogoutDialog(content: error.message, btnText: "Login");
        // networkStates.onError(apiReturnType, error.message);
      } else {
        networkStates.onErrorBloc(apiReturnType, "Something went wrong..!");
      }
    }
  }

  dynamic _processResponse(http.Response response) {
    Logger.doLog("HTTP status code : ${response.statusCode}");
    switch (response.statusCode) {
      case 200 || 201 || 400:
        try {
          var responseJson = json.decode(response.body);
          var statusCode = responseJson[KEY_STATUS_CODE];
          Logger.doLog("statusCode body : $statusCode");
          if (statusCode == 200) {
            return responseJson;
          } else if (statusCode == 401) {
            var msg = responseJson[KEY_MESSAGE];
            throw UnAuthorizedException(msg, "");
          } else {
            var msg = responseJson[KEY_MESSAGE];
            throw FetchDataException(
              msg,
              "",
            );
          }
        } catch (error) {
          if (error is UnAuthorizedException) {
            throw UnAuthorizedException(error.message, "");
          }
          if (error is FetchDataException) {
            throw FetchDataException(error.message, "");
          } else {
            throw FetchDataException('Error occurred : $error', "");
          }
        }

      case 401:
        throw UnAuthorizedException(
            "Your session has been expired. Please login again.", "");

      case 403:
        var responseJson = json.decode(response.body);
        var msg = responseJson[KEY_MESSAGE];
        throw UnAuthorizedException(msg, "");

      default:
        Logger.doLog("Error : ${utf8.decode(response.bodyBytes)}");
        throw FetchDataException(
            'Error occurred with code : ${response.statusCode}', "");
    }
  }

  void showLogoutDialog(
      {String? title, required String content, required String btnText}) {
    Logger.doLog("showLogoutDialog ");
    showDialog(
      barrierDismissible: false,
      context: AppNavigation.navKey.currentContext!,
      builder: ((context) {
        return PopScope(
          canPop: false,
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
              ElevatedButton(
                onPressed: () {
                  doLogout(false);
                },
                child: Text(
                  btnText,
                  style: textStyleMontserratBold.copyWith(),
                ),
              )
            ],
          ),
        );
      }),
    ).then((value) {
      Logger.doLog("showLogoutDialog then");
    });
  }
}
