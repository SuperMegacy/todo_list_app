import 'package:flutter/material.dart';

class AddTodoForm extends StatefulWidget {
  final VoidCallback onCancel;
  final Function(String) onSubmit;

  const AddTodoForm({
    super.key,
    required this.onCancel,
    required this.onSubmit,
  });

  @override
  State<AddTodoForm> createState() => _AddTodoFormState();
}

class _AddTodoFormState extends State<AddTodoForm> {
  final _controller = TextEditingController();
  String? errorText;

  void handleSubmit() {
    final title = _controller.text.trim();
    if (title.isEmpty) {
      setState(() {
        errorText = 'Title cannot be empty';
      });
      return;
    }

    widget.onSubmit(title);
    _controller.clear();
    setState(() => errorText = null);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _controller,
          decoration: InputDecoration(
            labelText: 'Enter todo title',
            errorText: errorText,
            filled: true,
            fillColor: theme.inputDecorationTheme.fillColor,
            border: theme.inputDecorationTheme.border,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            ElevatedButton(
              onPressed: handleSubmit,
              child: const Text('Submit'),
            ),
            const SizedBox(width: 10),
            TextButton(
              onPressed: widget.onCancel,
              child: const Text('Cancel'),
            ),
          ],
        ),
      ],
    );
  }
}
