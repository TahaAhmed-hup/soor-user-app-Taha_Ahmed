import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CounterWidget extends StatelessWidget {
  final String title;
  final int value;
  final VoidCallback onAdd;
  final VoidCallback onMinus;

  const CounterWidget({
    super.key,
    required this.title,
    required this.value,
    required this.onAdd,
    required this.onMinus,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 14.sp)),
        SizedBox(height: 14.h),
        Container(
          height: 36.h,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white24),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Row(
              children: [
                IconButton(
                  onPressed: onAdd,
                  icon: Icon(Icons.add, size: 16.sp),
                  padding: EdgeInsets.zero,
                ),
                Expanded(
                  child: Center(
                    child: Text('$value', style: TextStyle(fontSize: 14.sp)),
                  ),
                ),
                IconButton(
                  onPressed: onMinus,
                  icon: Icon(Icons.remove, size: 16.sp),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
