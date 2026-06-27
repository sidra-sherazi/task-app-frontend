class Task {


  final int id;

  final String title;

  final String description;

  final int priority;

  final String deadline;

  final bool completed;



  Task({

    required this.id,

    required this.title,

    required this.description,

    required this.priority,

    required this.deadline,

    required this.completed,

  });



  factory Task.fromJson(Map<String, dynamic> json){


    return Task(

      id: json['id'],

      title: json['title'] ?? "",

      description: json['description'] ?? "",

      priority: json['priority'] ?? 1,

      deadline: json['deadline'] ?? "",

      completed: json['completed'] ?? false,

    );


  }


}