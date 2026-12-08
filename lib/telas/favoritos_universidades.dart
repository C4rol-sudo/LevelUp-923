import 'package:flutter/material.dart';
import 'package:levelup/widget/estrutura_botao.dart';

import '../domain/universidade.dart';
import 'package:provider/provider.dart';

import '../provider/favorito_provider.dart';

class FavoritosUniversidades extends StatefulWidget {
  const FavoritosUniversidades({super.key});

  @override
  State<FavoritosUniversidades> createState() => _FavoritosUniversidadesState();
}

class _FavoritosUniversidadesState extends State<FavoritosUniversidades>{
  @override
  void initState(){
    super.initState();
  }

  Widget build(BuildContext context){
    List<Universidade> listaUniversidades = context.read<FavoritoProvider>().favoritosUni;
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xFFBDE0FE)),
      body: ListView.builder(
          itemCount: listaUniversidades.length,
          itemBuilder: (context, i){
            return EstruturaBotao(universidade: listaUniversidades[i]);
          }
      )
    );
  }
}