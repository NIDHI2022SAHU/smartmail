import 'api_urls.dart';

abstract class NetworkStates {
  void onBeforeLoad(ApiReturnType apiReturnType);
  void onErrorBloc(ApiReturnType apiReturnType, String errorMsg);
  void onSucess(ApiReturnType apiReturnType, dynamic jsonResponse);
}
