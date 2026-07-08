import 'package:flutter/material.dart';

import 'data/app_data.dart';
import 'screens/home_page.dart';
import 'utils.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppData.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: countNum,
      builder: (context, value, child) {
        return MaterialApp(
          title: "The Alps' Hotel",
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: kBlack,
            scaffoldBackgroundColor: kWhite,
          ),
          home: const HomePage(),
        );
      },
    );
  }
}
