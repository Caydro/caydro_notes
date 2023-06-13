import 'package:notes/UserAuthentication/getUser.dart';

class PluginsModel {
  String? title;
  String? link;
  String? pluginFolder;
  String userId;
  PluginsModel(
      {required this.link,
      required this.title,
      required this.pluginFolder,
      required this.userId});

  Map<String, dynamic> toMap() {
    return {
      "title": "$title",
      "link": link,
      "PluginFolder": pluginFolder,
      "id": userId
    };
  }
}
