import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';
import 'package:soor_user_app/features/orders/data/mock_data.dart';
import 'package:soor_user_app/core/widgets/choice_chip_group.dart';

class AdditionalDetailsSection extends StatelessWidget {
  final int selectedClothingIndex;
  final ValueChanged<int> onClothingChanged;

  final int selectedLanguageIndex;
  final ValueChanged<int> onLanguageChanged;

  final int selectedCoordinatorIndex;
  final ValueChanged<int> onCoordinatorChanged;

  const AdditionalDetailsSection({
    super.key,
    required this.selectedClothingIndex,
    required this.onClothingChanged,
    required this.selectedLanguageIndex,
    required this.onLanguageChanged,
    required this.selectedCoordinatorIndex,
    required this.onCoordinatorChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: AppColors.appBarColor,
          borderRadius: BorderRadius.circular(12.r)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOptionSection(
              title: 'نوع اللبس',
              options: MockData.clothingOptions,
              selectedIndex: selectedClothingIndex,
              onChanged: onClothingChanged,
            ),
            SizedBox(height: 12.h,),
            _buildOptionSection(
              title: 'اللغة المطلوبة',
              options: MockData.languageOptions,
              selectedIndex: selectedLanguageIndex,
              onChanged: onLanguageChanged,
            ),
            SizedBox(height: 12.h,),
            _buildOptionSection(
              title: 'هل يوجد منسق من طرفك',
              options: MockData.coordinatorOptions,
              selectedIndex: selectedCoordinatorIndex,
              onChanged: onCoordinatorChanged,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionSection({
    required String title,
    required List<String> options,
    required int selectedIndex,
    required ValueChanged<int> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 14.sp)),
        SizedBox(height: 12.h),
        ChoiceChipGroup(
          options: options,
          selectedIndex: selectedIndex,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
