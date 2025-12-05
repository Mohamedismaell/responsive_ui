import 'package:flutter/material.dart';
import 'package:learn_responsive/responsive_helper/size_provider.dart';
import 'package:learn_responsive/responsive_helper/sized_helper_extension.dart';
import 'package:learn_responsive/screens/test_screen.dart';

class CardItem extends StatelessWidget {
  const CardItem({super.key, required this.cardNum});
  final int cardNum;
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SizeProvider(
          baseSize: const Size(250, 250),
          width: constraints.minWidth,
          height: constraints.minHeight,
          child: Builder(
            builder: (context) {
              return Card(
                clipBehavior: Clip.antiAlias,
                child: SizedBox(
                  width: context.sizeProvider.width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        height: context.sizeProvider.height / 2,
                        color: Colors.black,
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(context.setMinSize(8)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Card Item $cardNum ',
                                style: TextStyle(
                                  fontSize: context.setFontSize(18),
                                ),
                              ),
                              SizedBox(height: context.setHeight(3)),

                              Expanded(
                                child: Text(
                                  'Card Item $cardNum',
                                  style: TextStyle(
                                    fontSize: context.setFontSize(14),
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                              SizedBox(height: context.setHeight(10)),
                              ElevatedButton(
                                onPressed: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => TestScreen(),
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.lightBlue,
                                ),
                                child: Text(
                                  'Buy',
                                  style: TextStyle(
                                    fontSize: context.setFontSize(14),
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  // child: Container(color: Colors.black),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
