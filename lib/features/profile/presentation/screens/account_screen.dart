import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/widgets/basic_app_bar.dart';
import 'package:soor_user_app/features/profile/widgets/account_text_field.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppBar(titleText: 'الحساب'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 26.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AccountTextField(
                title: 'رقم الجوال',
                hintText: '+966 000 000 00',
              ),
              AccountTextField(
                title: 'البريد الإلكترونى',
                hintText: 'info@gmail.com',
              ),
              AccountTextField(title: 'الاسم كامل', hintText: 'احمد محمد'),
              AccountTextField(
                title: 'كلمة المرور',
                hintText: '*********',
                isPassword: true,
              ),
              AccountTextField(
                title: 'كلمة المرور',
                hintText: '*********',
                isPassword: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
