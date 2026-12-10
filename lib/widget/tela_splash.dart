import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:levelup/telas/tela_inicial.dart';
import 'package:levelup/shared_prefs.dart';

class TelaSplash extends StatefulWidget {
  const TelaSplash({super.key});
  @override
  State<TelaSplash> createState() => _TelaSplashState();
}

class _TelaSplashState extends State<TelaSplash> {
  SharedPrefs prefs = SharedPrefs();

  @override
  void initState() {
    super.initState();
    loadData();
  }
  void loadData() async {
    bool status = await prefs.getUserStatus();
    await Future.delayed(Duration(seconds: 2));

    if(!mounted) return;
    if (status) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return TelaInicial();
          },
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return TelaInicial();
          },
        ),
      );
    }


  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF9CCFFD),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
        child: Icon(
          Icons.rocket_launch_rounded,
          size: 175,
          color: Colors.white,
          shadows: [
            Shadow(
              color: Colors.black.withValues(alpha: 0.25),
              offset: const Offset(2, 2),
              blurRadius: 6,
            ),
          ],
        ),
      ),
          const SizedBox(height: 10),
          Text('Level Up!',
            style: GoogleFonts.chewy(fontSize: 60, color: Colors.black, shadows: [
              Shadow(
              color: Colors.black.withValues(alpha: 0.25),
              offset: const Offset(2, 2),
              blurRadius: 10,
            ),
            ])

          )
      ]
      )
    );
  }
}
