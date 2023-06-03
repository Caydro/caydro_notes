import 'package:url_launcher/url_launcher.dart';

class CaydroUrlController {
  Future flutterGemsUrl() async {
    String url = "https://fluttergems.dev/";
    await launchUrl(Uri.parse(url));
  }
}
