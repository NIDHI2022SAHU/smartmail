import 'dart:convert';
import 'package:encrypt/encrypt.dart';

import '../constants/strings.dart';
import '../environment/environment.dart';
import 'helper.dart';

class SecureData {
  static String keyNew = Environment().config.cbcKey;
  static String ivNew = Environment().config.cbcKey.substring(0, 16);

  static final keyLebrateOld = Key.fromUtf8('560A18CD-6346-4CF0-A2E8-671F9B6B9EA9"');
  static final ivLebrateOld = IV.fromUtf8('560A18CD-6346-4CF0-A2E8-671F9B6B9EA9');
  static final keyLebrateNew = Key.fromUtf8(keyNew);
  static final ivLebrateNew = IV.fromUtf8(ivNew);

  static String encryptDataNew(String plainText) {
    if (plainText.isEmpty) {
      return KEY_EMPTY;
    }
    var encrypt =
    Encrypter(AES(keyLebrateNew, mode: AESMode.cbc, padding: "PKCS7"));
    var encrypted = encrypt.encrypt(plainText, iv: ivLebrateNew);
    var result = encrypted.base64;
    if (result.isEmpty) {
      return "";
    } else {
      return result;
    }
  }

  static String encryptDataOldEte(String plainText) {
    var encrypt =
    Encrypter(AES(keyLebrateOld, mode: AESMode.cbc, padding: "PKCS7"));
    var encrypted = encrypt.encrypt(plainText, iv: ivLebrateOld);
    var result = encrypted.base64;
    if (result.isEmpty) {
      return "";
    } else {
      return result;
    }
  }

  static String decryptDataNew(String plainText) {
    if (Helper.isStringNull(plainText)) {
      return "";
    }
    var encrypt =
    Encrypter(AES(keyLebrateNew, mode: AESMode.cbc, padding: "PKCS7"));
    var result =
    encrypt.decrypt(Encrypted.fromBase64(plainText), iv: ivLebrateNew);
    if (result.isEmpty) {
      return "";
    } else {
      return result;
    }
  }

  static String encryptWithBase64(String text) {
    List<int> data = utf8.encode(text);
    return base64Encode(data);
  }
}
