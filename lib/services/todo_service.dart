import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo.dart';

class TodoService {
  static const String baseUrl = 'http://jsonplaceholder.typicode.com';

  /// Fetches todos from the API and returns a list of Todo objects.
  static Future<List<Todo>> fetchTodos() async {
    final response = await http.get(Uri.parse('$baseUrl/todos'));
    // Check if the response is successful (status code 200)
    // If successful, decode the JSON response and map it to a list of Todo objects
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Todo.fromJson(json)).toList(); // Convert each JSON object to a Todo instance
    // If the response is not successful, throw an exception
    } else {
      throw Exception('Failed to load todos');
    }
  }
}
