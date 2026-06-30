import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AdminLiveMapScreen extends StatefulWidget {
  const AdminLiveMapScreen({super.key});

  @override
  State<AdminLiveMapScreen> createState() =>
      _AdminLiveMapScreenState();
}

class _AdminLiveMapScreenState
    extends State<AdminLiveMapScreen> {
  final FirebaseFirestore db =
      FirebaseFirestore.instance;

  GoogleMapController? mapController;

  StreamSubscription<QuerySnapshot>? driverStream;

  Set<Marker> markers = {};

  @override
  void initState() {
    super.initState();
    listenDrivers();
  }

  void listenDrivers() {
    driverStream = db
        .collection('driver_locations')
        .snapshots()
        .listen((snapshot) {
      final Set<Marker> newMarkers = {};

      LatLng? latestPosition;

      for (final doc in snapshot.docs) {
        final data =
        doc.data() as Map<String, dynamic>;

        final bool gpsEnabled =
            data['gpsEnabled'] ?? false;

        if (!gpsEnabled) continue;

        final double lat =
        (data['lat'] ?? 0).toDouble();

        final double lng =
        (data['lng'] ?? 0).toDouble();

        if (lat == 0 || lng == 0) continue;

        final String driverName =
            data['driverName'] ?? 'Driver';

        final String carName =
            data['carName'] ?? 'Unknown Vehicle';

        final String locationName =
            data['locationName'] ?? 'Unknown';

        final String status =
            data['status'] ?? 'Unknown';

        final double speed =
        (data['speed'] ?? 0).toDouble();

        final double fuel =
        (data['fuel'] ?? 0).toDouble();

        final LatLng position = LatLng(lat, lng);

        latestPosition = position;

        newMarkers.add(
          Marker(
            markerId: MarkerId(doc.id),
            position: position,

            icon:
            BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueRed,
            ),

            infoWindow: InfoWindow(
              title: driverName,
              snippet:
              'Vehicle: $carName\n'
                  'Speed: ${speed.toStringAsFixed(0)} km/h\n'
                  'Fuel: ${fuel.toStringAsFixed(0)}%\n'
                  'Status: $status\n'
                  'Location: $locationName',
            ),
          ),
        );
      }

      if (!mounted) return;

      setState(() {
        markers = newMarkers;
      });

      if (latestPosition != null &&
          mapController != null) {
        mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: latestPosition,
              zoom: 16,
            ),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    driverStream?.cancel();
    mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Live Driver Tracking',
        ),
        centerTitle: true,
      ),

      body: GoogleMap(
        initialCameraPosition:
        const CameraPosition(
          target: LatLng(
            2.0469,
            45.3182,
          ),
          zoom: 12,
        ),

        onMapCreated: (controller) {
          mapController = controller;
        },

        markers: markers,

        myLocationEnabled: true,
        myLocationButtonEnabled: true,

        zoomControlsEnabled: true,
        compassEnabled: true,

        mapToolbarEnabled: true,
        trafficEnabled: true,

        buildingsEnabled: true,

        mapType: MapType.normal,
      ),
    );
  }
}