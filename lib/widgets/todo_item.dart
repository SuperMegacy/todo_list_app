import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/todo.dart';

/// Widget representing a single todo item with animations and actions.
class TodoItem extends StatefulWidget {
  final Todo todo;
  final Function(int id, String newTitle) onEdit;
  final Function(int id) onDelete;
  final Function(int id, bool newStatus) onToggle;

  const TodoItem({
    super.key,
    required this.todo,
    required this.onEdit,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  State<TodoItem> createState() => _TodoItemState();
}

class _TodoItemState extends State<TodoItem> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnim;
  bool isDeleted = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _editDialog(BuildContext context) {
    final TextEditingController controller = TextEditingController(text: widget.todo.title);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Edit Todo'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Enter new title'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newTitle = controller.text.trim();
              if (newTitle.isNotEmpty) {
                widget.onEdit(widget.todo.id, newTitle);
                Navigator.pop(context);
              }
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _handleDelete() async {
    setState(() => isDeleted = true);
    await Future.delayed(const Duration(milliseconds: 300));
    widget.onDelete(widget.todo.id);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dismissible(
      key: ValueKey(widget.todo.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        _handleDelete();
        return false;
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: const Color.fromRGBO(244, 67, 54, 0.8),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: SlideTransition(
        position: _slideAnim,
        child: AnimatedOpacity(
          opacity: isDeleted ? 0.0 : 1.0,
          duration: const Duration(milliseconds: 300),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            margin: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: isDark
                  ? (widget.todo.completed ? Colors.green.shade900 : Colors.orange.shade900)
                  : (widget.todo.completed ? Colors.green.shade50 : Colors.orange.shade50),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: const Color.fromRGBO(0, 0, 0, 0.05),
                  blurRadius: 4,
                  offset: const Offset(2, 2),
                ),
              ],
            ),
            child: ListTile(
              leading: IconButton(
                icon: Icon(
                  widget.todo.completed ? Icons.check_box : Icons.check_box_outline_blank,
                  color: widget.todo.completed ? Colors.green : Colors.grey,
                ),
                onPressed: () => widget.onToggle(widget.todo.id, !widget.todo.completed),
              ),
              title: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  decoration: widget.todo.completed
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                ),
                child: Text(widget.todo.title),
              ),
              trailing: Wrap(
                spacing: 6,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blueAccent),
                    onPressed: () => _editDialog(context),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: _handleDelete,
                  ),
                ],
              ),
            ),
          ).animate().fade(duration: 300.ms).scale(),
        ),
      ),
    );
  }
}
