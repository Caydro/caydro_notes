class NotesModel {
  String note;
  String description;
  String time;

  NotesModel(
      {required this.note, required this.description, required this.time});

  factory NotesModel.fromdata(var data) {
    return NotesModel(
        note: data["note"],
        description: data["description"],
        time: data["time"]);
  }
}
