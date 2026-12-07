

import 'package:material_ui/material_ui.dart';
import 'package:numbergenerator/pages/frontScreen.dart';

class App extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NumGen(),
    );
  }
}
