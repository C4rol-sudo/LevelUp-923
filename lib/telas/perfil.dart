import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:levelup/bd/desempenho_dao.dart';
import 'package:levelup/domain/desempenho.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:levelup/telas/map_page.dart';


class Perfil extends StatefulWidget {
  const Perfil({super.key});


  @override
  State<Perfil> createState() => _PerfilState();
}


class _PerfilState extends State<Perfil> {
  List<Desempenho> listaDesempenho = [];
  final DesempenhoDao _desempenhoDao = DesempenhoDao();


  @override
  void initState() {
    super.initState();
    carregarDados();
  }


  void carregarDados() async {
    List<Desempenho> dados = await _desempenhoDao.listarDesempenho();
    setState(() {
      listaDesempenho = dados;
    });
  }


  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(
        title: Text('Meu Perfil', style: GoogleFonts.chewy(fontSize: 38)),
        backgroundColor: const Color(0xFFC1ACEF),
        centerTitle: true,
      ),
      backgroundColor: const Color(0xFFE4DBFA),
      body: Column(
        children: [
          const SizedBox(height: 20),
          CircleAvatar(
            radius: 45,
            backgroundColor: const Color(0xFFC1ACEF),
            child: Icon(Icons.person, size: 45, color: Color(0xFFFAFAFA)),
          ),
          const SizedBox(height: 10),
          Text("Marina Santos", style: GoogleFonts.lora(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),

          Text("Seu local de prova:", style: GoogleFonts.lora(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),

          Card(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.location_on, color: Color(0xFFC1ACEF), size: 32),
              title: Text(
                "Escola Estadual Professor José Quintela Cavalcante",
                style: GoogleFonts.lora(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              subtitle: const Text("Arapiraca - AL"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              //PARTE DA IMPLEMENTAÇÃO DO GOOGLE MAPS
              onTap: () async {
              },
            ),
          ),
          const SizedBox(height: 30),


          const Text("Seu Desempenho:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),



          Expanded(
            child: ListView.builder(
              itemCount: listaDesempenho.length,
              itemBuilder: (context, i) {
                Desempenho item = listaDesempenho[i];


                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: ListTile(
                    leading: Icon(Icons.bar_chart, color: Color(0xFFC1ACEF)),
                    title: Text(item.materia),
                    subtitle: Text("Acertos: ${item.acertos} de ${item.total}"),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}