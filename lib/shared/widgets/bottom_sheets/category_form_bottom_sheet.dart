import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/shared/widgets/buttons/confirm_button.dart';
import 'package:todo_app/shared/widgets/color_picker/color_picker_list_view.dart';
import 'package:todo_app/shared/widgets/fields/title_field.dart';
import 'package:todo_app/shared/widgets/text/form_subtitle.dart';
import 'package:todo_app/shared/widgets/text/form_title.dart';

class CategoryFormBottomSheet extends StatefulWidget {
  final String title;
  final String subtitle;
  final String buttonLabel;
  final String initialTitle;
  final CategoryColor initialColor;

  const CategoryFormBottomSheet({
    super.key,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.initialTitle,
    required this.initialColor,
  });

  static Future<({String title, CategoryColor color})?> show({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String buttonLabel,
    required String initialTitle,
    required CategoryColor initialColor,
  }) async {
    return await showModalBottomSheet<({String title, CategoryColor color})>(
      showDragHandle: true,
      enableDrag: true,
      isDismissible: true,
      isScrollControlled: true,
      useRootNavigator: true,
      context: context,
      builder: (context) => CategoryFormBottomSheet(
        title: title,
        subtitle: subtitle,
        buttonLabel: buttonLabel,
        initialTitle: initialTitle,
        initialColor: initialColor,
      ),
      sheetAnimationStyle: AnimationStyle(
        curve: Curves.bounceInOut,
        duration: Durations.medium4,
      ),
    );
  }

  @override
  State<CategoryFormBottomSheet> createState() =>
      _CategoryFormBottomSheetState();
}

class _CategoryFormBottomSheetState extends State<CategoryFormBottomSheet> {
  final _titleController = TextEditingController();
  late CategoryColor selectedColor;
  final formKey = GlobalKey<FormState>(debugLabel: 'categoryFormKey');
  @override
  void initState() {
    super.initState();
    _titleController.text = widget.initialTitle;
    selectedColor = widget.initialColor;
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!formKey.currentState!.validate()) {
      return;
    }
    final title = _titleController.text.trim();
    log(
      '${widget.buttonLabel} category with name: $title and color: $selectedColor',
    );

    final result = (title: title, color: selectedColor);
    Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return GestureDetector(
      key: ValueKey('CategoryFormGestureDetector'),
      onTap: () => FocusScope.of(context).unfocus(),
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
              TitleField(titleController: _titleController),
              const SizedBox(height: 8),
              ColorPickerListView(
                initialColor: widget.initialColor,
                onColorSelected: (color) {
                  setState(() {
                    selectedColor = color;
                  });
                },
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
