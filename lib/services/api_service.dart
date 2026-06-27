import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task.dart';

class ApiService {

  static const String baseUrl = "http://127.0.0.1:8000/api/tasks/";

  // GET TASKS
  static Future<List<Task>> getTasks() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((json) => Task.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load tasks");
    }
  }

  // ADD TASK
static Future<void> addTask(
  String title,
  String description,
  DateTime deadline,
  int priority,
) async {

  final response = await http.post(
    Uri.parse(baseUrl),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "title": title,
      "description": description,
      "priority": priority,
      "deadline": deadline.toIso8601String().split("T")[0],
      "completed": false,
    }),
  );

  if (response.statusCode != 201) {
    throw Exception("Failed to add task");
  }
}

  // UPDATE STATUS
  static Future<void> updateTaskStatus(int id, bool status) async {
    final url = "$baseUrl$id/";

    final response = await http.patch(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "completed": status,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to update task");
    }
  }
  // DELETE TASK
static Future<void> deleteTask(int id) async {


  final response = await http.delete(

    Uri.parse("$baseUrl$id/"),

  );


  if(response.statusCode != 204){

    throw Exception(
      "Delete failed ${response.body}"
    );

  }

}



// EDIT TASK
static Future<void> updateTask(

int id,

String title,

String description,

int priority,

String deadline,


) async {


final response = await http.put(

  Uri.parse("$baseUrl$id/"),


  headers: {

    "Content-Type": "application/json",

  },


  body: jsonEncode({

    "title": title,

    "description": description,

    "priority": priority,

    "completed": false,

    "deadline": "2026-12-31",

  }),

);



if(response.statusCode != 200){

  throw Exception(
    "Update failed ${response.body}"
  );

}


}
}