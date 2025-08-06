import 'package:flutter/material.dart';

/// Dialog widget to edit a todo title with validation.
class EditTodoDialog extends StatefulWidget {
  final String initialTitle;
  final void Function(String newTitle) onSubmit;

  const EditTodoDialog({
    super.key,
    required this.initialTitle,
    required this.onSubmit,
  });

  @override
  State<EditTodoDialog> createState() => _EditTodoDialogState();
}

class _EditTodoDialogState extends State<EditTodoDialog> {
  late TextEditingController _controller;
  String? errorText;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialTitle);
  }

  void handleSave() {
    final newTitle = _controller.text.trim();
    if (newTitle.isEmpty) {
      setState(() {
        errorText = 'Todo title cannot be empty.';
      });
      return;
    }
    widget.onSubmit(newTitle);
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Todo'),
      content: TextField(
        controller: _controller,
        decoration: InputDecoration(
          labelText: 'Todo Title',
          errorText: errorText,
          border: const OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: handleSave,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
// This dialog allows users to edit the title of a todo item.
// It validates the input to ensure the title is not empty before submitting.