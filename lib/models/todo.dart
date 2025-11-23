class Todo {
  final String id;
  String title;
  bool done;
  String status;

  Todo({
    required this.id,
    required this.title,
    this.done = false,
    this.status = "created",
  });

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'],
      title: json['title'],
      done: json['done'],
      status: json['status'] ?? "created",
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'done': done, 'status': status};
  }
}
