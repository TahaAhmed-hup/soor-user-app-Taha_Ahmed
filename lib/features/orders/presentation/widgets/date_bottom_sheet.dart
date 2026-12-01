import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';
import 'package:soor_user_app/core/widgets/basic_app_button.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:flutter/material.dart' as flutter;


class DateBottomSheet extends StatefulWidget {
  const DateBottomSheet({super.key});

  @override
  State<DateBottomSheet> createState() => _DateBottomSheetState();
}

class _DateBottomSheetState extends State<DateBottomSheet> {
  DateTime focusedDay = DateTime.now();
  DateTime? selectedDay;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Material(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        clipBehavior: Clip.antiAlias,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'اختر التاريخ',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () => context.pop(),
                      icon: Icon(Icons.close,color: Colors.white,),
                    ),
                  ],
                ),

                SizedBox(height: 12.h),

                flutter.Material(
                  color: AppColors.backgroundColor,
                  child: TableCalendar(
                    locale: 'ar',
                    firstDay: DateTime(
                      DateTime.now().year,
                      DateTime.now().month,
                      DateTime.now().day
                    ),
                    lastDay: DateTime.now().add(Duration(days: 365)),
                    focusedDay: focusedDay,
                    selectedDayPredicate: (day) {
                      return isSameDay(selectedDay, day);
                    },
                    enabledDayPredicate: (day){
                      return !day.isBefore(
                        DateTime.now().subtract(
                          Duration(
                            hours: DateTime.now().hour,
                            minutes: DateTime.now().minute,
                            seconds: DateTime.now().second
                          )
                        )
                      );
                    },
                    startingDayOfWeek: StartingDayOfWeek.saturday,
                    headerStyle: HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                      leftChevronIcon: Icon(
                        Icons.chevron_left,
                        color: AppColors.appTextColor,
                      ),
                      rightChevronIcon: Icon(
                        Icons.chevron_right,
                        color: AppColors.appTextColor,
                      ),
                      titleTextStyle: TextStyle(
                        fontSize: 15.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    daysOfWeekStyle: DaysOfWeekStyle(
                      weekdayStyle: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.appTextColor,
                      ),
                      weekendStyle: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.appTextColor,
                      ),
                    ),
                    
                    calendarStyle: CalendarStyle(
                      outsideDaysVisible: false,
                      
                      defaultTextStyle: TextStyle(
                        fontSize: 13.sp,
                        color: AppColors.appTextColor,
                      ),
                      todayDecoration: BoxDecoration(
                        color: AppColors.appBarColor,
                        shape: BoxShape.circle,
                      ),
                      todayTextStyle: TextStyle(
                        color: AppColors.appTextColor,
                        fontSize: 13.sp,
                      ),
                  
                      selectedDecoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        shape: BoxShape.circle,
                      ),
                      selectedTextStyle: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      
                    ),
                    onDaySelected: (selected, focused) {
                      setState(() {
                        selectedDay = selected;
                        focusedDay = focused;
                      });
                    },
                    onPageChanged: (focused) {
                      setState(() {
                        focusedDay = focused;
                      });
                    },
                  ),
                ),

                SizedBox(height: 16.h),
                BasicAppButton(
                  onPressed: selectedDay == null
                      ? null
                      : () {
                          context.pop(selectedDay);
                        },
                  title: 'التالى',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
