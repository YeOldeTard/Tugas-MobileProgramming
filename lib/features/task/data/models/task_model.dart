class Task {
  final int? id;
  final String title;
  final String? description;
  final String? priority;
  final String? dueDate;
  final String? status;
  
  

  Task({
    this.id,
    required this.title,
    this.description,
    this.priority,
    this.dueDate,
    this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'priority': priority,
      'dueDate': dueDate,
      'status': status,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      priority: map['priority'],
      dueDate: map['dueDate'],
      status: map['status'],
    );
  }
}