class Task {
  String title;
  bool isDone;
  DateTime? time;

  Task({required this.title, this.isDone = false, this.time});

  Map<String, dynamic> toJson() => {
    "title": title,
    "isDone": isDone,
    "time": time?.toIso8601String(), // save ISO time as string
  };

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      title: json["title"],
      isDone: json["isDone"],
      time: json["time"] != null ? DateTime.parse(json["time"]) : null,
    );
  }
}
