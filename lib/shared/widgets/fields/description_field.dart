import 'package:flutter/material.dart';

class DescriptionField extends StatelessWidget {
  const DescriptionField({
    super.key,
    required TextEditingController descriptionController,
  }) : _descriptionController = descriptionController;

  final TextEditingController _descriptionController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _descriptionController,
      maxLines: 5,
      maxLength: 512,
      decoration: InputDecoration(
        labelText: 'Description',
        hintText: 'Enter task description',
      ),
    );
  }
}
