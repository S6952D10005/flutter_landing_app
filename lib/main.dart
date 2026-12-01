import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'views/home_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Landing App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(textTheme: GoogleFonts.kanitTextTheme()),
      home: const HomeUI(),
    );
  }
}
