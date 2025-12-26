import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:learn_responsive/responsive_helper/size_provider.dart';
import 'package:learn_responsive/responsive_helper/sized_helper_extension.dart';
import 'package:learn_responsive/screens/cards_view.dart';
import 'package:learn_responsive/screens/test_screen.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'screens/test_screen.dart';

void main() {
  runApp(
    //   ScreenUtilInit(
    //     designSize: const Size(375, 812),
    //     minTextAdapt: true,
    //     splitScreenMode: false,
    //     builder: (context, child) {
    //       return DevicePreview(
    //         enabled: !kReleaseMode,
    //         builder: (context) => const MyApp(),
    //       );
    //     },
    //   ),
    DevicePreview(enabled: !kReleaseMode, builder: (context) => const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  //! Font size scalling not correct for this version **minTextAdapt**  ===> Not Working
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      useInheritedMediaQuery: true,
      builder: (context, child) {
        return MaterialApp(title: 'My App', home: TestScreen());
      },
    );
  }

  // This widget is the root of your application.
  // @override
  // Widget build(BuildContext context) {
  //   return SizeProvider(
  //     baseSize: const Size(375, 812),
  //     width: context.screenWidth,
  //     height: context.screenHeight,
  //     child: MaterialApp(builder: DevicePreview.appBuilder, home: CardsView()),
  //   );
  // }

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
