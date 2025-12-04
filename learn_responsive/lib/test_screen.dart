import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.amber,
      body: SafeArea(
        child: Column(
          children: [
            // Padding(
            //   padding: EdgeInsets.only(top: 110.r),
            //   child: Image.asset('lib/assets/images/hands.png'),
            // ),
            110.verticalSpace,
            Image.asset(
              'lib/assets/images/hands.png',
              width: 496.w,
              height: 300.h,
              fit: BoxFit.cover,
            ),
            Spacer(),
            Column(
              children: [
                Text(
                  'Nuntium',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                24.verticalSpace,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 80.0),
                  child: SizedBox(
                    width: 216.w,
                    height: 48.h,
                    child: Text(
                      textAlign: TextAlign.center,
                      'All news in one place, be the first to know last news',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                64.verticalSpace,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.r),
                  child: SizedBox(
                    width: 336.w,
                    height: 56.h,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF465AD6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      onPressed: () {},
                      child: Text(
                        'Get Started',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            16.verticalSpace,
          ],
        ),
      ),
    );
  }
}
