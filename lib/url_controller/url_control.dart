import 'package:url_launcher/url_launcher.dart';

class CaydroUrlController {
  Future flutterGemsUrl() async {
    String url = "https://fluttergems.dev/";
    await launchUrl(Uri.parse(url));
  }

  Future gitHub() async {
    String url = "https://github.com/";
    await launchUrl(Uri.parse(url));
  }

  Future<void> doSearch(String text) async {
    try {
      await launchUrl(Uri.parse('https://www.google.com/search?q=${text}'));
    } catch (e) {
      throw Exception(" Couldn't Launch: $e ");
    }
  }
}
