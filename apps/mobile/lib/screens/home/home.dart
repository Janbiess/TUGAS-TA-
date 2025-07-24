import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:vehicle_radar/components/detail_vehicle.dart';
import 'package:vehicle_radar/components/kendaraan_terdekat_sheet.dart';
import 'package:vehicle_radar/components/themes.dart';
import 'package:vehicle_radar/services/api.dart';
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

  Position? myLocation;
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
    final auth = await getAuthFromStorage();
    myMarkerDetail = {
      ...(await MarkerService.getMyMarkerDetail() ?? {}),

      "detail": {
        'id': auth?['id'] ?? '',
        'nama': auth?['nama'] ?? '',
        'plat_nomor': auth?['plat_nomor'] ?? '',
        'merk': auth?['merk'] ?? '',
        'tipe': auth?['tipe'] ?? '',
        'warna': auth?['warna'] ?? '',
      },
    };

    setState(() {});
  }

  setInterval() {
    Timer.periodic(const Duration(milliseconds: 1000), (timer) async {
      if (myLocation == null) return;
      _getMyLocation();
      updateMarkers();
    });
  }

  @override
  void initState() {
    super.initState();
    loadCustomMarker();
    loadMyMarkerDetail();
    setInterval();
  }

  List<Marker> markers = [];
  List<Map<String, dynamic>> nearby = [];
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
            },
            markers: {
              if (myLocationMarker != null) myLocationMarker!,
              ...markers,
            },
            zoomControlsEnabled: false,
            myLocationButtonEnabled: false,
            mapToolbarEnabled: false,
          ),

          // nearby alert
          if (nearby.isNotEmpty)
            Positioned(
              top: 10,
              right: 16,
              child: Column(
                children: [
                  // FloatingActionButton.large(
                  //   onPressed: () async {
                  //     await _controller.future.then((controller) async {
                  //       await controller.animateCamera(CameraUpdate.zoomIn());
                  //     });
                  //   },
                  //   child: Icon(
                  //     Icons.warning_rounded,
                  //     color: Themes.primaryColor,
                  //   ),
                  // ),
                  GestureDetector(
                    onTap: () async {
                      showKendaraanTerdekatBottomSheet(context, nearby);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.warning_rounded, color: Colors.white),
                          SizedBox(width: 8),
                          Text(
                            'Ada ${nearby.length} kendaraan mendekat!',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Positioned(
            bottom: 50,
            left: 16,
            child: Column(
              children: [
                FloatingActionButton.small(
                  onPressed: () async {
                    updateMarkers();
                  },
                  child: Icon(Icons.refresh, color: Themes.primaryColor),
                ),
                SizedBox(height: 1),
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
    updateMarkers();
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

    myLocation = await Geolocator.getCurrentPosition();
    if (myMarkerDetail != null) {
      myMarkerDetail = {
        ...myMarkerDetail!,
        'latitude': myLocation!.latitude,
        'longitude': myLocation!.longitude,
        'heading': myLocation!.heading,
      };
    }

    myLocationMarker = Marker(
      rotation: myLocation!.heading,
      markerId: const MarkerId('me'),
      position: LatLng(myLocation!.latitude, myLocation!.longitude),
      icon: carYellowMarker ?? BitmapDescriptor.defaultMarker,
      onTap: () async {
        if (myMarkerDetail == null) return;
        showDetailVehicleBottomSheet(context, {
          ...myMarkerDetail!,
          'latitude': myLocation!.latitude,
          'longitude': myLocation!.longitude,
          'heading': myLocation!.heading,
        }, isMe: true);
      },
    );

    return myLocation!;
  }

  updateMarkers() async {
    if (myLocation == null) return;
    final markers = await MarkerService.getRealtimeMarkers(
      heading: myLocation!.heading,
      latitude: myLocation!.latitude,
      longitude: myLocation!.longitude,
    );

    nearby = [];
    this.markers =
        markers.map((marker) {
          calculateDistance(marker);
          return Marker(
            markerId: MarkerId(marker['id']),
            rotation: double.parse(marker['heading']?.toString() ?? '0'),
            position: LatLng(
              double.parse(marker['latitude']?.toString() ?? '0'),
              double.parse(marker['longitude']?.toString() ?? '0'),
            ),
            icon: carMarker ?? BitmapDescriptor.defaultMarker,
            infoWindow: InfoWindow(
              title: marker['detail']?['plat_nomor'] ?? '-',
            ),
            onTap: () {
              showDetailVehicleBottomSheet(context, marker);
            },
          );
        }).toList();

    setState(() {});
  }

  calculateDistance(Map<String, dynamic> marker) {
    if (myLocation == null) return 0;
    double distanceInMeters = Geolocator.distanceBetween(
      myLocation!.latitude,
      myLocation!.longitude,
      double.parse(marker['latitude']?.toString() ?? '0'),
      double.parse(marker['longitude']?.toString() ?? '0'),
    );

    if (distanceInMeters <= 30) {
      nearby.add({
        ...marker,
        'jarak': '${distanceInMeters.toStringAsFixed(0)} meter',
      });
    }

    return distanceInMeters;
  }
}
