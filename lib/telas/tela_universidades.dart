import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:levelup/domain/universidade.dart';
import 'package:levelup/widget/estrutura_botao.dart';

import '../api/universidade_api.dart';
import 'favoritos_universidades.dart';

class TelaUniversidades extends StatefulWidget {
  const TelaUniversidades({super.key});

  @override
  State<TelaUniversidades> createState() => _TelaUniversidadesState();
}

class _TelaUniversidadesState extends State<TelaUniversidades> {
  late Future<List<Universidade>> futureLista;

  @override
  void initState() {
    super.initState();
    futureLista = UniversidadeApi().listarUniversidades();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: 20),
        backgroundColor: const Color(0xFFBDE0FE),
        actions: [
          IconButton(
            onPressed: (){
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => FavoritosUniversidades()
                  )
              );
            },
            icon: Icon(Icons.favorite, size: 30, shadows: [
              Shadow(
                color: Colors.black26,
                blurRadius: 6,
                offset: Offset(2, 4),
              ),
            ],),
            color: Colors.pinkAccent,
              style: IconButton.styleFrom(
                side: const BorderSide(
                    color: Color(0xFF8FCCFF),
                    width: 14
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              )


          ),
    ]
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 15),
            Center(
              child: Text(
                "Universidades Públicas",
                style: GoogleFonts.chewy(
                  color: Colors.black,
                  fontSize: 38,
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
            const SizedBox(height: 20),
            Expanded(
              child: FutureBuilder<List<Universidade>>(
                future: futureLista,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    List<Universidade> listaUniversidades = snapshot.requireData;
                    return buildListView(listaUniversidades);
                  }

                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildListView(List<Universidade> listaUniversidades) {
    return ListView.builder(
      itemCount: listaUniversidades.length,
      itemBuilder: (context, i) {
        return EstruturaBotao(universidade: listaUniversidades[i]);
      },
    );
  }
}
