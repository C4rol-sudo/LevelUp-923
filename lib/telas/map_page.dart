import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';



class MapPage extends StatefulWidget {

  final LatLng location;

  final Set<Marker> markers;



  const MapPage({super.key, required this.location, required this.markers});


  @override
  State<MapPage> createState() => MapSampleState();
}


class MapSampleState extends State<MapPage> {

  final Completer<GoogleMapController> _controller = Completer<GoogleMapController>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        markers: widget.markers,
        mapType: MapType.normal,
        initialCameraPosition: CameraPosition(
          target: widget.location,
          zoom: 14,
        ),
        onMapCreated: (GoogleMapController controller) {//quando o mapa termina de ser desenhado
          _controller.complete(controller);
        },
      ),
    );
  }
}
