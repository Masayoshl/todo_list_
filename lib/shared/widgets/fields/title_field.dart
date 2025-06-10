import 'package:flutter/material.dart';

class TitleField extends StatelessWidget {
  const TitleField({super.key, required TextEditingController titleController})
    : _titleController = titleController;

  final TextEditingController _titleController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: true,
      controller: _titleController,
      maxLength: 32,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Title',
        hintText: 'Enter task title',
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Title can\'t be empty';
        }
        if (value.trim().length < 3) {
          return 'Title is too short';
        }
        return null;
      },
    );
  }
}
