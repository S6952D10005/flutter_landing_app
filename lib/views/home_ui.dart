import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'a01_page_ui.dart';
import 'b01_page_ui.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  static const Color _bgColor = Color(0xFF3B0046);
  static const Color _pink = Color(0xFFF59BEB);
  static const Color _blue = Color(0xFF1F41BB);

  void _goTo(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  Widget _menuButton(String text, Color color, Widget page) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () => _goTo(page),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: SvgPicture.asset(
                    'assets/images/home_banner.svg',
                    height: 220,
                  ),
                ),
              ),
              _menuButton('Go to A Page', _pink, const A01PageUI()),
              const SizedBox(height: 28),
              _menuButton('Go to B Page', _blue, const B01PageUI()),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }
}
