import 'package:flutter/material.dart';
import 'package:learn_responsive/widget/card_item.dart';
// import 'package:learn_responsive/responsive_helper/size_provider.dart';
// import 'package:learn_responsive/responsive_helper/sized_helper_extension.dart';

class UsingSizeProvider extends StatelessWidget {
  const UsingSizeProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Responsive UI')),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: 10,
        itemBuilder: (context, index) => CardItem(cardNum: index),
      ),
    );
  }
}
//* horizental list 
// Column(  
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           SizeProvider(
//             baseSize: const Size(250, 250),
//             width: context.setMinSize(250),
//             height: context.setMinSize(250),
//             child: Builder(
//               builder: (context) {
//                 return SizedBox(
//                   height: context.sizeProvider.height,
//                   child: ListView(
//                     scrollDirection: Axis.horizontal,
//                     children: List.generate(
//                       10,
//                       (index) => CardItem(cardNum: index),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),