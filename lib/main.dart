import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/routes/app_router.dart';
import 'package:soor_user_app/core/themes/theme/app_theme.dart';
import 'package:soor_user_app/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        locale: Locale('ar'),
        supportedLocales: [Locale('ar'), Locale('en')],
        debugShowCheckedModeBanner: false,
        theme: AppTheme.appTheme,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
      ),
    );
  }
}
