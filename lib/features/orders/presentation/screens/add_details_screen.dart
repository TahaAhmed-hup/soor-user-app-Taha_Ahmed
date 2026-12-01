import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/routes/app_routes.dart';
import 'package:soor_user_app/core/widgets/basic_app_bar.dart';
import 'package:soor_user_app/core/widgets/basic_app_button.dart';
import 'package:soor_user_app/features/orders/presentation/widgets/additional_details_section.dart';
import 'package:soor_user_app/features/orders/presentation/widgets/booking_details_section.dart';
import 'package:soor_user_app/features/orders/presentation/widgets/date_bottom_sheet.dart';
import 'package:soor_user_app/features/orders/presentation/widgets/notes_text_field.dart';
import 'package:soor_user_app/features/orders/presentation/widgets/service_count_section.dart';
import 'package:soor_user_app/features/orders/presentation/widgets/time_bottom_sheet.dart';

class AddDetailsScreen extends StatefulWidget {
  const AddDetailsScreen({super.key});

  @override
  State<AddDetailsScreen> createState() => _AddDetailsScreenState();
}

class _AddDetailsScreenState extends State<AddDetailsScreen> {
  final TextEditingController _notesController = TextEditingController();

  DateTime? selectedDateTime;

  int worksCount = 3;
  int serviceHours = 1;

  int selectedClothingIndex = 0;
  int selectedLanguageIndex = 0;
  int selectedCoordinatorIndex = 0;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectedDateTime() async {
    final selectedDate = await showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      builder: (context) => DateBottomSheet(),
    );

    if (selectedDate == null || !mounted) return;

    final selectedTime = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (context) => TimeBottomSheet(),
    );

    if (selectedTime == null || !mounted) return;

    final match = RegExp(r'\d+').firstMatch(selectedTime);

    if (match == null) return;

    int hour = int.parse(match.group(0)!);

    if (selectedTime.contains('م') && hour < 12) {
      hour += 12;
    } else if (selectedTime.contains('ص') && hour == 12) {
      hour = 0;
    }

    setState(() {
      selectedDateTime = DateTime(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
        hour,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: BasicAppBar(titleText: 'التفاصيل'),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BookingDetailsSection(
                  selectedDateTime: selectedDateTime,
                  onTap: _selectedDateTime,
                ),
                SizedBox(height: 16.h),
                ServiceCountSection(
                  worksCount: worksCount,
                  serviceHours: serviceHours,
                  onWorkerMinus: () {
                    if (worksCount > 1) {
                      setState(() {
                        worksCount--;
                      });
                    }
                  },
                  onWorkerPlus: () {
                    setState(() {
                      worksCount++;
                    });
                  },
                  onHoursMinus: () {
                    if (serviceHours > 1) {
                      setState(() {
                        serviceHours--;
                      });
                    }
                  },
                  onHoursPlus: () {
                    setState(() {
                      serviceHours++;
                    });
                  },
                ),
                SizedBox(height: 16.h),
                AdditionalDetailsSection(
                  selectedClothingIndex: selectedClothingIndex,
                  onClothingChanged: (value) {
                    setState(() {
                      selectedClothingIndex = value;
                    });
                  },
                  selectedLanguageIndex: selectedLanguageIndex,
                  onLanguageChanged: (value) {
                    setState(() {
                      selectedLanguageIndex = value;
                    });
                  },
                  selectedCoordinatorIndex: selectedCoordinatorIndex,
                  onCoordinatorChanged: (value) {
                    setState(() {
                      selectedCoordinatorIndex = value;
                    });
                  },
                ),
                SizedBox(height: 16.h),
                NotesTextField(controller: _notesController),
                SizedBox(height: 17.h),
                BasicAppButton(
                  onPressed: () {
                    context.push(AppRoutes.checkOut);
                  },
                  title: '( 1500 ريال ) طلب',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
