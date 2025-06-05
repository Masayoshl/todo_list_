import 'package:flutter/material.dart';

class TitleFiled extends StatelessWidget {
  const TitleFiled({super.key, required TextEditingController titleController})
    : _titleController = titleController;

  final TextEditingController _titleController;

  @override
  Widget build(BuildContext context) {
    return TextField(
      autofocus: true,
      controller: _titleController,
      maxLength: 32,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Title',
        hintText: 'Enter task title',
      ),
    );
  }
}
