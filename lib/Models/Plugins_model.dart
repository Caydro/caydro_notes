class PluginsModel {
  String? title;
  String? link;
  String? pluginFolder;

  PluginsModel(
      {required this.link, required this.title, required this.pluginFolder});

  Map<String, dynamic> toMap() {
    return {
      "title": "$title",
      "link": link,
      "PluginFolder": pluginFolder,
    };
  }
}
