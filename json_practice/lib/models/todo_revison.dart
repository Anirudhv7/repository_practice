class TodoRevison {
  final int id;
  final String title;
  final bool isCompleted;
  final String? notes;
  final int priority;

  TodoRevison({
    required this.id,
    required this.title,
    this.isCompleted = false,
    this.notes,
    this.priority = 2,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      "id": id,
      "title": title,
      "isCompleted": isCompleted,
      "notes": notes,
      "priority": priority,
    };
    return json;
  }

  TodoRevison.fromJson(Map<String, dynamic> json)
    : id = json["id"] as int,
      title = json["title"] as String,
      isCompleted = json["isCompleted"] as bool? ?? false,
      notes = json["notes"] as String?,
      priority = json["priority"] as int? ?? 2;

  TodoRevison copyWith({
    int? id,
    String? title,
    bool? isCompleted,
    int? priority,
  }) {
    return TodoRevison(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      priority: priority ?? this.priority,
      notes: notes,
    );
  }
}
