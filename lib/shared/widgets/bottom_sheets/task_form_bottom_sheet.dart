import 'package:flutter/material.dart';
import 'package:todo_app/shared/widgets/buttons/confirm_button.dart';
import 'package:todo_app/shared/widgets/fields/description_filed.dart';
import 'package:todo_app/shared/widgets/fields/title_field.dart';
import 'package:todo_app/shared/widgets/text/form_subtitle.dart';
import 'package:todo_app/shared/widgets/text/form_title.dart';

class TaskFormBottomSheet extends StatefulWidget {
  final String title;
  final String subtitle;
  final String buttonLabel;
  final String initialTitle;
  final String initialDescription;

  const TaskFormBottomSheet({
    super.key,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.initialTitle,
    required this.initialDescription,
  });

  static Future<({String title, String? description})?> show({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String buttonLabel,
    required initialTitle,
    required String initialDescription,
  }) async {
    return await showModalBottomSheet<({String title, String? description})>(
      showDragHandle: true,
      enableDrag: true,
      isDismissible: true,
      isScrollControlled: true,
      useRootNavigator: true,
      context: context,

      builder: (context) => TaskFormBottomSheet(
        title: title,
        subtitle: subtitle,
        buttonLabel: buttonLabel,
        initialTitle: initialTitle,
        initialDescription: initialDescription,
      ),
      sheetAnimationStyle: AnimationStyle(
        curve: Curves.bounceInOut,
        duration: Durations.medium4,
      ),
    );
  }

  @override
  State<TaskFormBottomSheet> createState() => _TaskFormBottomSheetState();
}

class _TaskFormBottomSheetState extends State<TaskFormBottomSheet> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  final formKey = GlobalKey<FormState>(debugLabel: 'taskFormKey');
  @override
  void initState() {
    _titleController = TextEditingController(text: widget.initialTitle);
    _descriptionController = TextEditingController(
      text: widget.initialDescription,
    );
    super.initState();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!formKey.currentState!.validate()) return;
    final name = _titleController.text.trim();
    final description = _descriptionController.text.trim();

    final taskData = (title: name, description: description);
    Navigator.of(context).pop(taskData);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return GestureDetector(
      key: ValueKey('TaskFormGestureDetector'),
      onTap: () {
        // Более агрессивный unfocus для множественных полей
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },

      child: Container(
        padding: EdgeInsets.only(left: 16, right: 16, bottom: 24 + bottomInset),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              FormTitle(text: widget.title),
              FormSubtitle(text: widget.subtitle),
              const SizedBox(height: 8),
              FocusScope(child: TitleField(titleController: _titleController)),
              const SizedBox(height: 4),
              FocusScope(
                child: DescriptionField(
                  descriptionController: _descriptionController,
                ),
              ),
              const SizedBox(height: 4),
              ConfirmButton(onPressed: _submit, label: widget.buttonLabel),
            ],
          ),
        ),
      ),
    );
  }
}
