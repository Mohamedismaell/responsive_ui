import 'package:flutter/material.dart';
import 'package:learn_responsive/responsive_helper/size_provider.dart';
import 'package:learn_responsive/responsive_helper/sized_helper_extension.dart';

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
              child: SizeProvider(
                baseSize: Size(496, 300),
                width: context.setMinSize(496),
                height: context.setMinSize(300),
                child: Builder(
                  builder: (context) {
                    return Image.asset(
                      'lib/assets/images/hands.png',
                      width: double.infinity,
                      // width: context.sizeProvider.width,
                      height: context.sizeProvider.height,
                      fit: BoxFit.cover,
                    );
                  },
                ),
              ),
            ),
            Column(
              children: [
                Text(
                  'Nuntium',
                  style: TextStyle(
                    fontSize: context.setFontSize(24),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: context.setMinSize(24)),
                SizeProvider(
                  baseSize: Size(216, 50),
                  width: context.setMinSize(216),
                  height: context.setMinSize(50),
                  child: Builder(
                    builder: (context) {
                      return SizedBox(
                        width: context.sizeProvider.width,
                        height: context.sizeProvider.height,
                        child: Text(
                          textAlign: TextAlign.center,
                          'All news in one place, be the first to know last news',
                          style: TextStyle(
                            fontSize: context.setFontSize(16),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: context.setMinSize(60)),
                SizeProvider(
                  baseSize: Size(336, 56),
                  width: context.setMinSize(336),
                  height: context.setMinSize(56),
                  child: Builder(
                    builder: (context) {
                      return SizedBox(
                        width: context.sizeProvider.width,
                        height: context.sizeProvider.height,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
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
                              fontSize: context.setFontSize(16),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: context.setMinSize(16)),
          ],
        ),
      ),
    );
  }
}
