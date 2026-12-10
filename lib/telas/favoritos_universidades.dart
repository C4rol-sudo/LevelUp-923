import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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

  @override
  Widget build(BuildContext context){
    List<Universidade> listaUniversidades = context.watch<FavoritoProvider>().favoritosUni;
    return Scaffold(
        appBar: AppBar(backgroundColor: Color(0xFFBDE0FE)),
        body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
                children: [
                  const SizedBox(height:15),
                  Center(
                    child: Text(
                      "Universidades Favoritadas",
                      style: GoogleFonts.chewy(
                        color: Colors.black,
                        fontSize: 33,
                        shadows: const [
                          Shadow(
                            offset: Offset(4, 4),
                            blurRadius: 10,
                            color: Colors.black12,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height:20),
                  Expanded(
                      child: ListView.builder(
                          itemCount: listaUniversidades.length,
                          itemBuilder: (context, i){
                            return EstruturaBotao(universidade: listaUniversidades[i]);
                          }
                      )
                  ),
                ]
            )
        )
    );
  }
}
