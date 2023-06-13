class CaydroMediaQueryCondetion {
  double PluginCrossAxis(double width) {
    if (width > 200) {
      return 2;
    } else if (width > 1200) {
      return 7;
    } else {
      return 1;
    }
  }
}
