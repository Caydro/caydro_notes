import 'package:notes/Consts/Colors.dart';
import 'package:window_manager/window_manager.dart';

class CaydroWindowsManager {
  Future toolBarController() async {
    await windowManager.ensureInitialized(); //Must be called
    //waitUntilReadyToShow ==> Optional method to use, requires modification of native runner - Read docs of the package.
    await windowManager.waitUntilReadyToShow().then((_) async {
      await windowManager
          .setTitleBarStyle(TitleBarStyle.normal); //Hiding the titlebar
      await windowManager.setBackgroundColor(CaydroColors().klightTitleBack);
      await windowManager.setTitleBarStyle(TitleBarStyle.normal);
      await windowManager.setTitle(
          "Caydro Assistant"); //We don't have a titlebar, this title appears in Task Manager for example.
      await windowManager.show(); //Finally show app window.
    });
  }
}
