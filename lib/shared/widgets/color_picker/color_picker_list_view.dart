import 'package:flutter/material.dart';
import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/shared/widgets/color_picker/color_picker_item.dart';

class ColorPickerListView extends StatefulWidget {
  final CategoryColor? initialColor;
  final ValueChanged<CategoryColor> onColorSelected;
  final double height;
  const ColorPickerListView({
    super.key,
    this.initialColor,
    required this.onColorSelected,
    this.height = 60,
  });

  @override
  State<ColorPickerListView> createState() => _ColorPickerListViewState();
}

class _ColorPickerListViewState extends State<ColorPickerListView> {
  late CategoryColor _selectedColor;

  @override
  void initState() {
    super.initState();
    _selectedColor = widget.initialColor ?? CategoryColor.values.first;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: CategoryColor.values.length,
        itemBuilder: (context, index) {
          final currentColor = CategoryColor.values[index];
          return ColorPikerItem(
            color: currentColor.color,
            isSelected: _selectedColor == currentColor,
            onTap: () {
              if (_selectedColor == currentColor) {
                return;
              }
              setState(() {
                _selectedColor = currentColor;
              });
              widget.onColorSelected(currentColor);
            },
          );
        },
      ),
    );
  }
}
