import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:levelup/api/conquistas_api.dart';

  class MapConquistasPage extends StatefulWidget{
  const MapConquistasPage({super.key});

  @override
  State<MapConquistasPage> createState() => _MapConquistasPageState();
}

  class _MapConquistasPageState extends State<MapConquistasPage>{
    final Completer<GoogleMapController> _controller = Completer<GoogleMapController>();
    final ConquistasApi _conquistasApi = ConquistasApi();
    late Future<List<AlunoDestaque>> _futureConquistas;

    static const CameraPosition _positionInicial = CameraPosition(
      target: LatLng(-15.793889, -47.882778),
        zoom: 4,
    );

    final Map<String, LatLng> _coordenadasPorEstado = {
      'AL': const LatLng(-9.6498, -35.7089),
      'SP': const LatLng(-23.5505, -46.6333),
      'RJ': const LatLng(-22.9068, -43.1729),
      'MG': const LatLng(-19.9167, -43.9345),
      'BA': const LatLng(-12.9714, -38.5014),
      'PE': const LatLng(-8.0476, -34.8770),
      'CE': const LatLng(-3.7172, -38.5433),
      'PR': const LatLng(-25.4284, -49.2733),
      'RS': const LatLng(-30.0346, -51.2177),
    };

    @override
    void initState(){
      super.initState();
      _futureConquistas = _conquistasApi.fetchConquistasEnem();
    }

    Set<Marker> _criarMarcadores(List<AlunoDestaque> alunos){
      return alunos.map((aluno){
        final bool semCoordenadaReal = aluno.latitude == -15.793889 && aluno.longitude == -47.882778;
        final LatLng posicao = semCoordenadaReal
        ? (_coordenadasPorEstado[aluno.estado.toUpperCase()] ?? const LatLng(-15.793889, -47.882778))
            : LatLng (aluno.latitude, aluno.longitude);

        return Marker(
          markerId: MarkerId(aluno.nome),
          position: posicao,
          infoWindow: InfoWindow(
            title: aluno.nome,
            snippet: '${aluno.conquista} (${aluno.estado})',
          ),
        );

      }).toSet();
    }

    @override
    Widget build(BuildContext context){
      return Scaffold(
        appBar: AppBar(
          title: const Text('Mapa de Conquistas'),
          backgroundColor: Colors.teal,
        ),
        body: FutureBuilder<List<AlunoDestaque>>(
          future: _futureConquistas,
          builder: (context, snapshot){
            if (snapshot.connectionState == ConnectionState.waiting){
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError){
              return const Center(child: Text('Erro ao carregar os dados do mapa.'));
            }
            final alunos = snapshot.data ?? [];
            final marcadores = _criarMarcadores(alunos);

            return GoogleMap(
              mapType: MapType.normal,
              initialCameraPosition: _positionInicial,
              markers: marcadores,
              onMapCreated: (GoogleMapController controller){
                _controller.complete(controller);
              },
            );
          },
        ),
      );
    }
  }
