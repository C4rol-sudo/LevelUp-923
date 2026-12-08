import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../domain/localizacao_uni.dart';
import '../domain/universidade.dart';

class MapaUniversidades extends StatefulWidget {
  final LocalizacaoUni localizacao;
  final Universidade universidade;

  const MapaUniversidades({
    super.key,
    required this.localizacao,
    required this.universidade,
  });

  @override
  State<MapaUniversidades> createState() => _MapaUniversidadesState();
}

class _MapaUniversidadesState extends State<MapaUniversidades> {
  final Completer<GoogleMapController> _controller = Completer<GoogleMapController>();

  late CameraPosition _cameraPosition;
  late Set<Marker> _markers;

  @override
  void initState() {
    super.initState();

    final double lat = widget.localizacao.latitude ?? -9.7548;
    final double lng = widget.localizacao.longitude ?? -36.6615;
    final LatLng posicao = LatLng(lat, lng);

    _cameraPosition = CameraPosition(
      target: posicao,
      zoom: 15.0,
    );

    _markers = {
      Marker(
        markerId: MarkerId(widget.localizacao.cep),
        position: posicao,
        infoWindow: InfoWindow(
          title: widget.universidade.nome_fantasia,
          snippet: '${widget.universidade.municipio} - ${widget.universidade.uf} | CEP: ${widget.localizacao.cep}',
        ),
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.universidade.nome_fantasia),
      ),
      body: GoogleMap(
        mapType: MapType.normal,
        initialCameraPosition: _cameraPosition,
        markers: _markers,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
      ),
    );
  }
}