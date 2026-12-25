class Todo {
  final int id;
  final String title;
  final bool isCompleted;
  final String? notes;
  final int priority;

  Todo({
    required this.id,
    required this.title,
    this.notes,
    this.isCompleted = false,
    this.priority = 2,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      'id': id,
      'title': title,
      'isCompleted': isCompleted,
      'notes': notes,
      'priority': priority,
    };
    return json;
  }

  Todo.fromJson(Map<String, dynamic> json)
    : id = json['id'] as int,
      title = json['title'] as String,
      isCompleted = json['isCompleted'] as bool? ?? false,
      notes = json['notes'] as String?,
      priority = json['priority'] as int? ?? 2;
}
