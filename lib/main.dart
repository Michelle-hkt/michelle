import 'package:flutter/material.dart';
//import 'package:get/get.dart';
import 'package:shakes/views/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return /* GetMaterialApp */MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}

/* class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
 */
// class _MyHomePageState extends State<MyHomePage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Test App")),
//       body: Container(
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.brown, // couleur de fond
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: const RotatedBox(
//           quarterTurns: -1, // -1 = rotation 90° vers la gauche
//           child: Text(
//             "Shakes",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ), 
      
      
//       /* Container(
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.brown,
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Transform.rotate(
//           angle: -90 * 3.1416 / 180, // rotation de -90° en radians
//           child: const Text(
//             "Shakes",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ), */
//     );
//   }
// }
