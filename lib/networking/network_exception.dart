class NetWorkException implements Exception {
  final String message;
  final String url;

  NetWorkException(this.message, this.url);
}

class BadRequestException extends NetWorkException {
  BadRequestException(String message, String url) : super(message, url);
}

class FetchDataException extends NetWorkException {
  FetchDataException(String message, String url) : super(message, url);
}

class ApiNotRespondingException extends NetWorkException {
  ApiNotRespondingException(String message, String url) : super(message, url);
}

class UnAuthorizedException extends NetWorkException {
  UnAuthorizedException(String message, String url) : super(message, url);
}
