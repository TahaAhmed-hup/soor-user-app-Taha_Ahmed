import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/helper/validators.dart';
import 'package:soor_user_app/core/routes/app_routes.dart';
import 'package:soor_user_app/core/widgets/basic_app_bar.dart';
import 'package:soor_user_app/core/widgets/basic_app_button.dart';
import 'package:soor_user_app/core/widgets/basic_app_text_field.dart';
import 'package:soor_user_app/features/orders/presentation/widgets/location_summary_container.dart';

class ConfirmLocationScreen extends StatefulWidget {
  const ConfirmLocationScreen({super.key});

  @override
  State<ConfirmLocationScreen> createState() => _ConfirmLocationScreenState();
}

class _ConfirmLocationScreenState extends State<ConfirmLocationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _areaController = TextEditingController();
  final _houseNumberController = TextEditingController();
  final _floorController = TextEditingController();
  final _addressDetailsController = TextEditingController();

  @override
  void dispose() {
    _areaController.dispose();
    _houseNumberController.dispose();
    _floorController.dispose();
    _addressDetailsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: BasicAppBar(titleText: 'تأكيد الموقع'),
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 13.h,
                    ),
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LocationSummaryContainer(
                          address: 'الرياض, المملكة العربية السعوديه',
                          onEdit: () => context.pop(),
                        ),
                          
                        SizedBox(height: 24.h),
                        Text(
                          'بيانات إضافية للموقع',
                          textAlign: TextAlign.right,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 16.sp,
                              ),
                        ),
                          
                        SizedBox(height: 12.h),
                          
                        BasicAppTextField(
                          controller: _areaController,
                          hintText: 'اسم المنطقة',
                          validator: Validators.validateRequired,
                        ),
                          
                        SizedBox(height: 12.h),
                          
                        BasicAppTextField(
                          controller: _houseNumberController,
                          hintText: 'رقم المنزل',
                          validator: Validators.validateRequired,
                        ),
                          
                        SizedBox(height: 12.h),
                          
                        BasicAppTextField(
                          controller: _floorController,
                          hintText: 'رقم الدور',
                          validator: Validators.validateRequired,
                        ),
                          
                        SizedBox(height: 12.h),
                          
                        BasicAppTextField(
                          controller: _addressDetailsController,
                          hintText: 'تفاصيل اضافية للعنوان ',
                          validator: Validators.validateRequired,
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: BasicAppButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        context.push(AppRoutes.addDetaills);
                      }
                    },
                    title: 'تأكيد',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
