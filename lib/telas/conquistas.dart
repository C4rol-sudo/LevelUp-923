import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:levelup/bd/conquistas_dao.dart';

class Conquistas extends StatefulWidget {
  const Conquistas({super.key});

  @override
  State<Conquistas> createState() => _ConquistasState();
}

class _ConquistasState extends State<Conquistas> {
  final ConquistasDao _conquistasDao = ConquistasDao();

  List<Map<String, dynamic>> listaConquistas = [];

  @override
  void initState() {
    super.initState();
    _carregarConquistas();
  }

  void _carregarConquistas() async {
    final dados = await _conquistasDao.listarConquistas();
    setState(() {
      listaConquistas = dados;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color(0xFF8FEAC4),
          title: Text('Conquistas', style: GoogleFonts.chewy(fontSize: 38)),
          centerTitle: true
      ),
      backgroundColor: Color(0xFFD0FFEC),

      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: listaConquistas.length,
        itemBuilder: (context, index) {
          final conquista = listaConquistas[index];
          final bool isDesbloqueado = conquista['desbloqueado'] == 1;

          return Card(
            color: Colors.white.withValues(alpha: 0.85),
            elevation: 2,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Icon(
                isDesbloqueado ? Icons.emoji_events : Icons.lock,
                color: isDesbloqueado ? Colors.amber : Colors.grey,
              ),
              title: Text(
                conquista['titulo'],
                style: GoogleFonts.inika(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(conquista['descricao'],
              style: GoogleFonts.inika()),
              onTap: () async {
                await _conquistasDao.atualizarConquista(conquista['id']);
                _carregarConquistas();
              },
            ),
          );
        },
      ),
    );
  }
}