import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/widgets/selectable_chip.dart';

enum ChipLayout { expanded, wrap }

class ChoiceChipGroup extends StatelessWidget {
  final List<String> options;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final ChipLayout layout;

  const ChoiceChipGroup({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onChanged,
    this.layout = ChipLayout.expanded,
  });

  @override
  Widget build(BuildContext context) {
    if (layout == ChipLayout.wrap) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Wrap(
          spacing: 8.w,
          runSpacing: 12.h,
          children: List.generate(
            options.length,
            (index) => SelectableChip(
              title: options[index],
              isSelected: selectedIndex == index,
              onTap: () => onChanged(index),
            ),
          ),
        ),
      );
    }
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        children: List.generate(
          options.length,
          (index) => Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: SelectableChip(
                title: options[index],
                isSelected: selectedIndex == index,
                onTap: () => onChanged(index),
                expandWidth: true,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
