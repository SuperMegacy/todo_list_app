import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/todo_service.dart';
import '../widgets/add_todo_form.dart';
import '../widgets/todo_item.dart';

/// Enum to represent filtering options
enum FilterType { all, done, notDone }

/// Main screen showing the todo list with all features.
class TodoListScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const TodoListScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  @override
  State<TodoListScreen> createState() => _TodoListScreenState(); // State class for TodoListScreen  
}

/// State class for TodoListScreen that manages the todo list state and UI.
class _TodoListScreenState extends State<TodoListScreen> {
  bool isLoading = true;
  bool hasError = false;
  bool showAddForm = false;
  FilterType currentFilter = FilterType.all;

  final List<Todo> todos = []; // List to hold fetched todos

  /// Initializes the state and fetches todos from the service.
  /// This method is called when the widget is first created.
  @override
  void initState() {
    super.initState();
    fetchTodos();
  }

/// Fetches todos from the service and updates the state.
  /// set loading state and handles errors if any occur during the fetch.
  Future<void> fetchTodos() async {
    setState(() {
      isLoading = true;
      hasError = false;
    });

// Fetch todos from the service
    // If the fetch is successful, update the todos list and set loading to false.
    try {
      final fetchedTodos = await TodoService.fetchTodos();
      setState(() {
        todos.clear();
        todos.addAll(fetchedTodos.take(10));// Limit to first 10 todos
        isLoading = false;
      });
    // If an error occurs, set hasError to true and stop loading.
    } catch (e) {
      setState(() {
        isLoading = false;
        hasError = true;
      });
    }
  }

// Callback methods to handle various actions on todos
  /// Handles toggling the completion status of a todo.
  void onToggleCompleted(int id, bool newStatus) {
    final index = todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      setState(() {
        todos[index] = Todo(
          userId: todos[index].userId,
          id: todos[index].id,
          title: todos[index].title,
          completed: newStatus,
        );
      });
    }
  }

// Callback method to handle deleting a todo.
  /// Shows a confirmation dialog before deleting the todo.
  void onDeleteTodo(int id) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Delete'),
          content: const Text('Are you sure you want to delete this todo?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            // Delete button that removes the todo from the list
            ElevatedButton(
              onPressed: () {
                setState(() {
                  todos.removeWhere((t) => t.id == id);
                });
                // Close the dialog and show a snackbar message
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Todo deleted')),
                );
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

// Callback method to handle adding a new todo.
  /// Creates a new todo and adds it to the list, then hides the add form.
  void onAddTodo(String title) {
    final newTodo = Todo(
      userId: 1,
      id: todos.length + 1,
      title: title,
      completed: false,
    );
    // Insert the new todo at the beginning of the list
    // and hide the add form.
    setState(() {
      todos.insert(0, newTodo);
      showAddForm = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Todo added successfully!')),
    );
  }

// Callback method to handle editing an existing todo.
  /// Finds the todo by id and updates its title, then shows a snackbar message.
  void onEditTodo(int id, String newTitle) {
    final index = todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      setState(() {
        todos[index] = Todo(
          userId: todos[index].userId,
          id: todos[index].id,
          title: newTitle,
          completed: todos[index].completed,
        );
      });
      // Show a snackbar message after updating the todo
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Todo updated successfully!')),
      );
    }
  }

/// Builds the main UI of the Todo List screen.
  /// It includes the app bar, body with todos, and functionality to add, edit, delete, and filter todos.
  @override 
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Set the theme based on the current dark mode setting
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.wb_sunny : Icons.nightlight_round),
            onPressed: widget.onToggleTheme,
            tooltip: 'Toggle Theme',
          ),
        ],
      ),
      // Use a Container with a gradient background for the body
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: widget.isDarkMode
                ? [Colors.black87, Colors.black54]
                : [Colors.blue[50]!, Colors.teal[50]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: buildBody(theme),
        ),
      ),
    );
  }
 
 /// Builds the body of the Todo List screen based on the current state.  /// It displays a loading indicator, error message, or the list of todos with filtering options.
  Widget buildBody(ThemeData theme) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    } else if (hasError) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Failed to fetch todos. Please try again.',
              style: TextStyle(color: Colors.red),
            ),
            // Retry button to fetch todos again
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: fetchTodos,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Retry'),
            )
          ],
        ),
      );
      // If not loading or error, display the list of todos with filtering options
    } else {
      final filteredTodos = todos.where((todo) {
        if (currentFilter == FilterType.done) return todo.completed;
        if (currentFilter == FilterType.notDone) return !todo.completed;
        return true;
      }).toList();
      // Build the main content of the screen with todos and filtering options
      // It includes an add button, filter chips, and the list of todos
      return Column(
        children: [
          if (!showAddForm)
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Add Todo'),
              onPressed: () {
                setState(() {
                  showAddForm = true;
                });
              },
              // Style the button with a teal background and white text
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          const SizedBox(height: 10),
// Filter chips to filter todos by status
          // Each chip allows the user to filter todos by all, done, or not done
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilterChip(
                label: const Text('All'),
                selected: currentFilter == FilterType.all,
                selectedColor: Colors.blue[200],
                checkmarkColor: Colors.white,
                onSelected: (_) => setState(() => currentFilter = FilterType.all),
              ),
              // Spacing between filter chips
              const SizedBox(width: 8),
              FilterChip(
                label: const Text('Done'),
                selected: currentFilter == FilterType.done,
                selectedColor: Colors.green[200],
                checkmarkColor: Colors.white,
                onSelected: (_) => setState(() => currentFilter = FilterType.done),
              ),
              
              const SizedBox(width: 8),
              FilterChip(
                label: const Text('Not Done'),
                selected: currentFilter == FilterType.notDone,
                selectedColor: Colors.orange[200],
                checkmarkColor: Colors.white,
                onSelected: (_) => setState(() => currentFilter = FilterType.notDone),
              ),
            ],
          ),

          const SizedBox(height: 10),
          // If showAddForm is true, display the AddTodoForm widget
          // This form allows the user to add a new todo
          if (showAddForm)
            AddTodoForm(
              onCancel: () => setState(() => showAddForm = false),
              onSubmit: onAddTodo,
            ),

          const SizedBox(height: 10),
          // Display the list of todos
          // If there are no todos to show, display a message
          Expanded(
            child: filteredTodos.isEmpty
                ? const Center(child: Text('No todos to show.'))
                : ListView.builder(
                    itemCount: filteredTodos.length,
                    itemBuilder: (context, index) {
                      return TodoItem(
                        todo: filteredTodos[index], // The todo item to display
                        onEdit: onEditTodo,
                        onDelete: onDeleteTodo,
                        onToggle: onToggleCompleted,
                      );
                    },
                  ),
          ),
        ],
      );
    }
  }
}
// This file defines the main screen of the Todo List application.
// It includes the app bar, body with todos, and functionality to add, edit, delete, and filter todos.
// The screen also supports dark mode and has a theme toggle button in the app bar.