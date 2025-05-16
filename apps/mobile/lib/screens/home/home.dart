import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:vehicle_radar/components/detail_vehicle.dart';
import 'package:vehicle_radar/components/themes.dart';
import 'package:vehicle_radar/services/marker.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(-5.3755774, 105.2466043),
    zoom: 2,
  );

  AssetMapBitmap? carMarker;
  AssetMapBitmap? carYellowMarker;
  AssetMapBitmap? motorMarker;

  Map<String, dynamic>? myMarkerDetail;

  loadCustomMarker() async {
    carMarker = await BitmapDescriptor.asset(
      ImageConfiguration(size: Size.square(50)),
      'assets/images/car.png',
    );
    carYellowMarker = await BitmapDescriptor.asset(
      ImageConfiguration(size: Size.square(50)),
      'assets/images/car-yellow.png',
    );
    motorMarker = await BitmapDescriptor.asset(
      ImageConfiguration(size: Size.square(80)),
      'assets/images/motor.png',
    );

    setState(() {});
  }

  loadMyMarkerDetail() async {
    myMarkerDetail = await MarkerService.getMyMarkerDetail();

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadCustomMarker();
    loadMyMarkerDetail();
  }

  Set<Marker> markers = {};
  Marker? myLocationMarker;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Vehicle Radar')),
      body: Stack(
        children: [
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: _kGooglePlex,
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
              _getMyLocationAndGoto();
              getMarkers();
            },
            markers: {
              if (myLocationMarker != null) myLocationMarker!,
              ...markers,
            },
            zoomControlsEnabled: false,
            myLocationButtonEnabled: false,
            mapToolbarEnabled: false,
          ),

          Positioned(
            bottom: 50,
            left: 16,
            child: Column(
              children: [
                FloatingActionButton.small(
                  onPressed: () async {
                    await _controller.future.then((controller) async {
                      await controller.animateCamera(CameraUpdate.zoomIn());
                    });
                  },
                  child: Icon(Icons.add, color: Themes.primaryColor),
                ),
                SizedBox(height: 1),
                FloatingActionButton.small(
                  onPressed: () async {
                    await _controller.future.then((controller) async {
                      await controller.animateCamera(CameraUpdate.zoomOut());
                    });
                  },
                  child: Center(
                    child: Icon(Icons.remove, color: Themes.primaryColor),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 50,
            right: 16,
            child: Column(
              children: [
                FloatingActionButton.extended(
                  label: Icon(Icons.info, color: Themes.primaryColor),
                  onPressed: () async {
                    if (myMarkerDetail == null) return;
                    showDetailVehicleBottomSheet(context, {
                      ...myMarkerDetail!,
                    }, isMe: true);
                  },
                ),
                SizedBox(height: 10),
                FloatingActionButton.extended(
                  label: Icon(Icons.my_location, color: Themes.primaryColor),
                  onPressed: () async {
                    if (myMarkerDetail == null) return;
                    _goto(
                      myMarkerDetail!['latitude']!,
                      myMarkerDetail!['longitude']!,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: _getMyLocationAndGoto,
      //   label: Icon(Icons.location_on, color: Themes.primaryColor),
      // ),
    );
  }

  Future<void> _goto(double lat, double long) async {
    CameraPosition position = CameraPosition(
      target: LatLng(lat, long),
      zoom: 18,
    );
    final GoogleMapController controller = await _controller.future;
    await controller.animateCamera(CameraUpdate.newCameraPosition(position));
    setState(() {});
  }

  Future<void> _getMyLocationAndGoto() async {
    Position location = await _getMyLocation();
    _goto(location.latitude, location.longitude);
  }

  Future<Position> _getMyLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }

    final location = await Geolocator.getCurrentPosition();
    if (myMarkerDetail != null) {
      myMarkerDetail = {
        ...myMarkerDetail!,
        'latitude': location.latitude,
        'longitude': location.longitude,
        'heading': location.heading,
      };
    }

    myLocationMarker = Marker(
      rotation: location.heading,
      markerId: const MarkerId('me'),
      position: LatLng(location.latitude, location.longitude),
      icon: carYellowMarker ?? BitmapDescriptor.defaultMarker,
      onTap: () async {
        if (myMarkerDetail == null) return;
        showDetailVehicleBottomSheet(context, {
          ...myMarkerDetail!,
          'latitude': location.latitude,
          'longitude': location.longitude,
          'heading': location.heading,
        }, isMe: true);
      },
    );

    return location;
  }

  getMarkers() async {
    final markers = await MarkerService.getRealtimeMarkers();
    for (var marker in markers) {
      this.markers.add(
        Marker(
          markerId: MarkerId(marker['id']),
          rotation: double.parse(marker['heading']?.toString() ?? '0'),
          position: LatLng(marker['latitude'], marker['longitude']),
          icon:
              marker['detail']?['jenis_kendaraan'] == 'MOTOR'
                  ? motorMarker ?? BitmapDescriptor.defaultMarker
                  : carMarker ?? BitmapDescriptor.defaultMarker,
          infoWindow: InfoWindow(title: marker['detail']?['plat_nomor'] ?? '-'),
          onTap: () {
            showDetailVehicleBottomSheet(context, marker);
          },
        ),
      );
    }
    setState(() {});
  }
}
