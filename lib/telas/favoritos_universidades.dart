import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:levelup/widget/estrutura_botao.dart';

class FavoritosUniversidades extends StatefulWidget {
  const FavoritosUniversidades({super.key});

  @override
  State<FavoritosUniversidades> createState() => _FavoritosUniversidadesState();
}

class _FavoritosUniversidadesState extends State<FavoritosUniversidades>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xFFBFFDE3)),
    );
  }
}