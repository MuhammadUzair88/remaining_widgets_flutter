// import 'package:flutter/material.dart';

// class Gridview extends StatefulWidget {
//   const Gridview({super.key});

//   @override
//   State<Gridview> createState() => _GridviewState();
// }

// class _GridviewState extends State<Gridview> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: GridView.count(
//         crossAxisSpacing: 11,
//         mainAxisSpacing: 12,
//         crossAxisCount: 2,
//         children: [
//           Container(color: Colors.amber),
//           Container(color: Colors.black),
//           Container(color: Colors.blue),
//           Container(color: Colors.green),
//           Container(color: Colors.purple),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class Gridview extends StatefulWidget {
  const Gridview({super.key});

  @override
  State<Gridview> createState() => _GridviewBuilderState();
}

class _GridviewBuilderState extends State<Gridview> {
  // Example list of colors
  final List<Color> colors = [
    Colors.amber,
    Colors.black,
    Colors.blue,
    Colors.green,
    Colors.purple,
    Colors.red,
    Colors.orange,
    Colors.teal,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        itemCount: colors.length, // total items
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // number of columns
          crossAxisSpacing: 11,
          mainAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          return Container(
            color: colors[index],
            child: Center(
              child: Text(
                "Item ${index + 1}",
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          );
        },
      ),
    );
  }
}
