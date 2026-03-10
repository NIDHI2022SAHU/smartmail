import '../environment/environment.dart';

final String baseUrl = Environment().config.apiHost;
final AUTH_USER = "${baseUrl}app/Login/AuthenticateUser";

enum ApiReturnType {
  AUTH_USER,
}
