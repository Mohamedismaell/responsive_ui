import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'test_screen.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => MyApp(), // Wrap your app
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: false,
      builder: (context, child) =>
          // ignore: deprecated_member_use
          MaterialApp(useInheritedMediaQuery: true, home: TestScreen()),
    );
  }

  // return
  //  MaterialApp(
  //   builder: (context, child) => ResponsiveBreakpoints.builder(
  //     breakpoints: [
  //       const Breakpoint(start: 0, end: 450, name: MOBILE),
  //       const Breakpoint(start: 451, end: 800, name: TABLET),
  //       const Breakpoint(start: 801, end: 1920, name: DESKTOP),
  //       const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
  //     ],
  //     child: child!,
  //   ),
  //   initialRoute: '/',
  //   onGenerateRoute: (settings) {
  //     late final Widget page;
  //     if (settings.name == '/') {
  //       page = TestScreen();
  //     }
  //     return MaterialPageRoute(
  //       builder: (context) => ResponsiveScaledBox(
  //         width: ResponsiveValue<double>(
  //           context,
  //           conditionalValues: const [
  //             Condition.between(start: 0, end: 450, value: 375),
  //             Condition.between(start: 450, end: 800, value: 500),
  //             Condition.between(start: 800, end: 1100, value: 600),
  //             Condition.between(start: 1100, end: 1400, value: 680),
  //             Condition.between(start: 1400, end: 9999, value: 900),
  //           ],
  //         ).value,
  //         child: page,
  //       ),
  //     );
  //   },
  //   // home: TestScreen(),
  // );
}
