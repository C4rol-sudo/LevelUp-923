import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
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
  late LatLng _posicaoUniversidade;

  @override
  void initState() {
    super.initState();

    final double lat = widget.localizacao.latitude ?? -9.7548;
    final double lng = widget.localizacao.longitude ?? -36.6615;
    _posicaoUniversidade = LatLng(lat, lng);

    _cameraPosition = CameraPosition(
      target: _posicaoUniversidade,
      zoom: 15.0,
    );

    _markers = {
      Marker(
        markerId: MarkerId(widget.localizacao.cep),
        position: _posicaoUniversidade,
        infoWindow: InfoWindow(
          title: widget.universidade.nome_fantasia,
          snippet: '${widget.universidade.municipio} - ${widget.universidade.uf} | CEP: ${widget.localizacao.cep}',
        ),
      ),
    };

    _carregarLocalizacaoUsuario();
  }

  Future<void> _carregarLocalizacaoUsuario() async {
    final pos = await obterLocalizacaoUsuario();
    if (pos != null && mounted) {
      final double distanciaEmMetros = Geolocator.distanceBetween(
        pos.latitude,
        pos.longitude,
        _posicaoUniversidade.latitude,
        _posicaoUniversidade.longitude,
      );

      final String distanciaFormatada = distanciaEmMetros < 1000
          ? '${distanciaEmMetros.toStringAsFixed(0)} m'
          : '${(distanciaEmMetros / 1000).toStringAsFixed(2)} km';

      setState(() {
        _markers.add(
          Marker(
            markerId: const MarkerId('usuario_atual'),
            position: LatLng(pos.latitude, pos.longitude),
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
            infoWindow: InfoWindow(
              title: 'Sua localização',
              snippet: 'Distância até a universidade: $distanciaFormatada',
            ),
          ),
        );
      });

      final controller = await _controller.future;
      controller.showMarkerInfoWindow(const MarkerId('usuario_atual'));
    }
  }

  Future<Position?> obterLocalizacaoUsuario() async {
    bool localizacaoLigada = await Geolocator.isLocationServiceEnabled();
    if (!localizacaoLigada) {
      print('A localização está desligada.');
      return null;
    }

    LocationPermission permissao = await Geolocator.checkPermission();
    if (permissao == LocationPermission.denied) {
      permissao = await Geolocator.requestPermission();
      if (permissao == LocationPermission.denied) {
        print('Permissão de localização negada.');
        return null;
      }
    }

    if (permissao == LocationPermission.deniedForever) {
      print('Permissão negada permanentemente. Abra as configurações.');
      return null;
    }

    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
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