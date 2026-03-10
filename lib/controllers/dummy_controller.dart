import '../utilities/logger.dart';
import 'base_controller.dart';

class DummyController extends BaseController {
  String userName = "Jaymin Patel";
  bool isLoading = false;

  DummyController(Object? arguments) {
    Logger.doLog("DummyController : initState DummyController");
    if (arguments != null) {
      final argumentIn = arguments as String;
      Logger.doLog("DummyController : argumentIn $argumentIn");
    }
    initState();
  }
  @override
  void dispose() {
    super.dispose();
    Logger.doLog("DummyController : dispose");
  }

  void initState() {
    Logger.doLog("DummyController : initState");
  }
}
