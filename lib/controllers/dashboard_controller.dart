import '../networking/api_urls.dart';
import '../networking/network_manager_generic.dart';
import '../networking/network_states.dart';
import '../utilities/logger.dart';
import 'base_controller.dart';

class DashboardController extends BaseController implements NetworkStates {
  bool isLoading = false;
  String currentLocation = "Fetching Location";
  late NetworkManagerGeneric _networkManagerGeneric;


  DashboardController(Object? arguments) {
    Logger.doLog("DashboardController : initState DashboardController");
    if (arguments != null) {
      final argumentIn = arguments as String;
      Logger.doLog("DashboardController : argumentIn $argumentIn");
    }
    initState();
  }

  @override
  void dispose() {
    super.dispose();
    Logger.doLog("DashboardController : dispose");
  }

  void initState() async {
    Logger.doLog("DashboardController : initState");
    _networkManagerGeneric = NetworkManagerGeneric(this);

    try {
      // final result = await _determinePosition();
      // Logger.doLog("_determinePosition : $result");
      // currentLocation = "Lat : ${result.latitude}, Long : ${result.longitude}";
      // notifyListeners();
    } catch (e) {
      currentLocation = e.toString();
      notifyListeners();
    }
    notifyListeners();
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
