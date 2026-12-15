import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:levelup/bd/desempenho_dao.dart';
import 'package:levelup/domain/desempenho.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:levelup/telas/map_page.dart';
import 'package:geolocator/geolocator.dart';


// Widget principal da tela de Perfil (StatefulWidget porque a tela atualiza dados dinâmicos)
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



  Future<Position> getCurrentPosition() async {//Garante que o mapa informará a localização atual
    bool serviceEnabled;
    LocationPermission permission;


    // 1. Verifica se o serviço de localização (GPS) do aparelho está ligado
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }


    // 2. Verifica se o app já tem permissão para acessar a localização
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      // Se ainda não tiver, exibe o pop-up pedindo permissão ao usuário
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }


    // 3. Verifica se o usuário bloqueou permanentemente a localização nas configurações
    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }


    // 4. Tudo certo: obtém e retorna a latitude e longitude atuais do dispositivo
    return await Geolocator.getCurrentPosition();
  }


  // Busca a lista de acertos/desempenho no banco de dados e atualiza a interface (setState)
  void carregarDados() async {
    List<Desempenho> dados = await _desempenhoDao.listarDesempenho();
    setState(() {
      listaDesempenho = dados;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior da tela
      appBar: AppBar(
        title: Text('Meu Perfil', style: GoogleFonts.chewy(fontSize: 38)),
        backgroundColor: const Color(0xFFC1ACEF),
        centerTitle: true,
      ),
      backgroundColor: const Color(0xFFE4DBFA),
      body: Column(
        children: [
          // Seção de foto (avatar) e nome da usuária
          const SizedBox(height: 20),
          CircleAvatar(
            radius: 45,
            backgroundColor: const Color(0xFFC1ACEF),
            child: Icon(Icons.person, size: 45, color: Color(0xFFFAFAFA)),
          ),
          const SizedBox(height: 10),
          Text("Marina Santos", style: GoogleFonts.lora(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),


          // Título da seção do local de prova
          Text("Seu local de prova:", style: GoogleFonts.lora(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),


          // Card clicável com o endereço do local de prova (UNEAL)
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.location_on, color: Color(0xFFC1ACEF), size: 32),
              title: Text(
                "Universidade Estadual de Alagoas - UNEAL",
                style: GoogleFonts.lora(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              subtitle: const Text("Arapiraca - AL"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),


              // Ação executada ao tocar no Card: pega o GPS, calcula a distância e abre o mapa
              onTap: () async {
                // Obtém a posição atual do usuário via GPS
                Position myLocationPosition = await getCurrentPosition();


                // Converte a posição do usuário para o formato LatLng usado pelo Google Maps
                LatLng myLocation = LatLng(
                  myLocationPosition.latitude,
                  myLocationPosition.longitude,
                );


                // Define as coordenadas fixas do destino (UNEAL - Campus I)
                LatLng unealLocation = const LatLng(
                  -9.748316294549909,
                  -36.65395527657425,
                );


                // Calcula a distância em linha reta (em metros) entre o usuário e a UNEAL
                double distance = Geolocator.distanceBetween(
                  myLocation.latitude,
                  myLocation.longitude,
                  unealLocation.latitude,
                  unealLocation.longitude,
                );
                // Converte a distância de metros para quilômetros
                double distanceInKm = distance / 1000;


                // Cria o conjunto de marcadores (pinos) que aparecerão no mapa
                Set<Marker> markers = {
                  // Marcador 1: posição atual do usuário
                  Marker(
                    markerId: const MarkerId('1'),
                    position: myLocation,
                    infoWindow: const InfoWindow(title: 'Você está aqui!'),
                  ),
                  // Marcador 2: localização da UNEAL com a distância formatada em 2 casas decimais
                  Marker(
                    markerId: const MarkerId('2'),
                    position: unealLocation,
                    infoWindow: InfoWindow(
                      title: 'UNEAL - Campus I',
                      snippet: 'Distância de ${distanceInKm.toStringAsFixed(2)} km',
                    ),
                  ),
                };


                // Navega para a tela do mapa enviando o location mylocation e os markers
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MapPage(
                      location: myLocation,
                      markers: markers,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 30),


          // Título da seção de desempenho nas matérias
          const Text("Seu Desempenho:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),


          // Lista dinâmica que exibe os cards de acertos por matéria carregados do banco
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
