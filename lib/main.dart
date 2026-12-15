import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:levelup/provider/conquistas_provider.dart';
import 'package:levelup/telas/tela_splash.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ConquistasProvider()),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: TelaSplash(),
      ),
    ),
  );
}
