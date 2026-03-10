import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../utilities/logger.dart';
import 'network_exception.dart';

class NetworkManager {
  static const int TIME_OUT_DURATION = 20;
  final dynamic headers = {
    "Content-Type": "application/json",
  };

  Future<dynamic> getCall(String url) async {
    var uri = Uri.parse(url);
    try {
      var response = await http.get(uri).timeout(
            const Duration(
              seconds: TIME_OUT_DURATION,
            ),
          );
      Logger.doLog("Res ${response.body}");
      return _processResponse(response);
    } on SocketException {
      throw FetchDataException("No Internet Connection..!", url);
    } on TimeoutException {
      throw ApiNotRespondingException(
          "Connection Timeout. Please Try Late..!", url);
    }
  }

  Future<dynamic> postCall(String url, dynamic reqBody) async {
    var uri = Uri.parse(url);
    var payload = json.encode(reqBody);
    Logger.doLog("postCall $payload");

    try {
      var response = await http.post(uri, headers: headers, body: payload);
      // Logger.doLog("Res ${response.body}");
      // Logger.doLog(_processResponse(response));
      return _processResponse(response);
    } on SocketException {
      throw FetchDataException("No Internet Connection..!", url);
    } on TimeoutException {
      throw ApiNotRespondingException(
          "Connection Timeout. Please Try Late..!", url);
    }
  }

  dynamic _processResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        try {
          var responseJson = json.decode(response.body);
          var statusCode = responseJson["StatusCode"].toString();
          if (statusCode == "200") {
            return responseJson;
          } else {
            var msg = responseJson["Status"];
            throw FetchDataException(
              msg,
              "",
            );
          }
        } catch (error) {
          if (error is FetchDataException) {
            throw FetchDataException(error.message, "");
          } else {
            throw FetchDataException('Error occured : $error', "");
          }
        }

      case 201:
        try {
          var responseJson = json.decode(response.body);
          var statusCode = responseJson["StatusCode"];
          if (statusCode == 200) {
            return responseJson;
          } else {
            var msg = responseJson["Status"];
            throw FetchDataException(
              msg,
              "",
            );
          }
        } catch (error) {
          if (error is FetchDataException) {
            throw FetchDataException(error.message, "");
          } else {
            throw FetchDataException('Error occured : $error', "");
          }
        }
      case 400:
        throw BadRequestException(utf8.decode(response.bodyBytes), "");
      case 401:
        throw UnAuthorizedException(utf8.decode(response.bodyBytes), "");
      case 403:
        throw UnAuthorizedException(utf8.decode(response.bodyBytes), "");
      default:
        throw FetchDataException(
            'Error occured with code : ${response.statusCode}', "");
    }
  }
}
