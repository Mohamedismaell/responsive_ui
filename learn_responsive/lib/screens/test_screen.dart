// import 'package:flutter/material.dart';
// import 'package:learn_responsive/responsive_helper/size_provider.dart';
// import 'package:learn_responsive/responsive_helper/sized_helper_extension.dart';

// //! Not active right now
// class TestScreen extends StatelessWidget {
//   const TestScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // backgroundColor: Colors.amber,
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: SizeProvider(
//                 baseSize: Size(496, 300),
//                 width: context.setMinSize(496),
//                 height: context.setMinSize(300),
//                 child: Builder(
//                   builder: (context) {
//                     return Image.asset(
//                       'lib/assets/images/hands.png',
//                       width: double.infinity,
//                       // width: context.sizeProvider.width,
//                       height: context.sizeProvider.height,
//                       fit: BoxFit.cover,
//                     );
//                   },
//                 ),
//               ),
//             ),
//             Column(
//               children: [
//                 Text(
//                   'Nuntium',
//                   style: TextStyle(
//                     fontSize: context.setFontSize(24),
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: context.setMinSize(24)),
//                 SizeProvider(
//                   baseSize: Size(216, 50),
//                   width: context.setMinSize(216),
//                   height: context.setMinSize(50),
//                   child: Builder(
//                     builder: (context) {
//                       return SizedBox(
//                         width: context.sizeProvider.width,
//                         height: context.sizeProvider.height,
//                         child: Text(
//                           textAlign: TextAlign.center,
//                           'All news in one place, be the first to know last news',
//                           style: TextStyle(
//                             fontSize: context.setFontSize(16),
//                             fontWeight: FontWeight.w400,
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 SizedBox(height: context.setMinSize(60)),
//                 SizeProvider(
//                   baseSize: Size(336, 56),
//                   width: context.setMinSize(336),
//                   height: context.setMinSize(56),
//                   child: Builder(
//                     builder: (context) {
//                       return SizedBox(
//                         width: context.sizeProvider.width,
//                         height: context.sizeProvider.height,
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color(0xFF465AD6),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           onPressed: () {},
//                           child: Text(
//                             'Get Started',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: context.setFontSize(16),
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: context.setMinSize(16)),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:learn_responsive/responsive_helper/sized_helper_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

//! Not active right now
class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.amber,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Image.asset(
                'lib/assets/images/hands.png',
                width: double.infinity,
                // height: context.sizeProvider.height,
                fit: BoxFit.cover,
              ),
            ),
            Column(
              children: [
                Text(
                  'Nuntium',
                  style: TextStyle(
                    // fontSize: context.setFontSize(24),
                    fontSize: 44,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                // SizedBox(height: context.setMinSize(24)),
                SizedBox(height: 24.h),
                SizedBox(
                  // width: context.sizeProvider.width,
                  // height: context.sizeProvider.height,
                  width: 215.w,
                  child: Text(
                    textAlign: TextAlign.center,
                    'All news in one place, be the first to know last news',
                    style: TextStyle(
                      fontSize: 16.sm,
                      height: 1.5,
                      // fontSize: context.setFontSize(16),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),

            // SizedBox(height: context.setMinSize(60)),
            SizedBox(height: 64),
            SizedBox(
              // width: context.sizeProvider.width,
              // height: context.sizeProvider.height,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(336.w, 56.h),
                    backgroundColor: const Color(0xFF465AD6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    'Get Started',
                    style: TextStyle(
                      color: Colors.white,
                      // fontSize: context.setFontSize(16),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            //!some how it Works
            16.verticalSpacingRadius,
            // SizedBox(height: 16.h),
          ],
        ),
        // SizedBox(height: context.setMinSize(16))
      ),
    );
  }
}
