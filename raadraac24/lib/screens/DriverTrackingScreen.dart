import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class DriverTrackingScreen extends StatefulWidget {
  const DriverTrackingScreen({super.key});

  @override
  State<DriverTrackingScreen> createState() =>
      _DriverTrackingScreenState();
}

class _DriverTrackingScreenState
    extends State<DriverTrackingScreen> {
  final FirebaseFirestore db =
      FirebaseFirestore.instance;

  final String uid =
      FirebaseAuth.instance.currentUser!.uid;

  StreamSubscription<Position>? positionStream;
  Timer? fuelTimer;

  bool isTracking = false;
  bool isOnDuty = true;

  double fuel = 100;
  double speed = 0;

  String driverName = "Driver";
  String carName = "Unknown Vehicle";
  String truckName = "Unknown Truck";
  String currentLocation = "Unknown";

  @override
  void initState() {
    super.initState();
    loadDriver();
  }

  Future<void> loadDriver() async {
    try {
      final userDoc =
      await db.collection("users").doc(uid).get();

      if (userDoc.exists) {
        driverName =
            userDoc.data()?["name"] ?? "Driver";
      }

      final vehicleSnapshot =
      await db.collection("vehicles").get();

      for (var doc in vehicleSnapshot.docs) {
        final data = doc.data();

        if ((data["driverName"] ?? "")
            .toString()
            .toLowerCase() ==
            driverName.toLowerCase()) {
          carName =
              data["carName"] ?? "Unknown Vehicle";

          truckName =
              data["truckName"] ?? "Unknown Truck";

          break;
        }
      }

      setState(() {});
    } catch (e) {
      debugPrint("LOAD DRIVER ERROR: $e");
    }
  }
  Future<void> startTracking() async {
    try {
      bool serviceEnabled =
      await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.red,
            content: Text("Please Turn ON GPS"),
          ),
        );
        return;
      }

      LocationPermission permission =
      await Geolocator.checkPermission();

      if (permission ==
          LocationPermission.denied) {
        permission =
        await Geolocator.requestPermission();
      }

      if (permission ==
          LocationPermission.denied ||
          permission ==
              LocationPermission.deniedForever) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.red,
            content: Text(
              "Location Permission Denied",
            ),
          ),
        );
        return;
      }

      setState(() {
        isTracking = true;
      });

      fuelTimer = Timer.periodic(
        const Duration(seconds: 30),
            (_) async {
          if (fuel > 0 && isTracking) {
            setState(() {
              fuel -= 1;
            });

            await db
                .collection("driver_locations")
                .doc(uid)
                .update({
              "fuel": fuel,
            });
          }
        },
      );

      positionStream =
          Geolocator.getPositionStream(
            locationSettings:
            const LocationSettings(
              accuracy:
              LocationAccuracy.bestForNavigation,
              distanceFilter: 5,
            ),
          ).listen(
                (Position position) async {
              try {
                double currentSpeed =
                    position.speed * 3.6;

                List<Placemark> places =
                await placemarkFromCoordinates(
                  position.latitude,
                  position.longitude,
                );

                String locationName = "Unknown";

                if (places.isNotEmpty) {
                  final place = places.first;

                  locationName =
                  "${place.subLocality ?? ''}, "
                      "${place.locality ?? ''}";
                }

                setState(() {
                  speed = currentSpeed;
                  currentLocation = locationName;
                });

                String status =
                currentSpeed > 5
                    ? "Moving"
                    : "Stopped";

                await db
                    .collection("driver_locations")
                    .doc(uid)
                    .set({
                  "driverUid": uid,
                  "driverName": driverName,
                  "carName": carName,

                  "lat": position.latitude,
                  "lng": position.longitude,

                  "speed": currentSpeed,
                  "fuel": fuel,

                  "locationName": locationName,

                  "gpsEnabled": true,
                  "status": status,
                  "isOnDuty": isOnDuty,

                  "updatedAt":
                  FieldValue.serverTimestamp(),
                }, SetOptions(merge: true));
              } catch (e) {
                debugPrint(
                  "LOCATION UPDATE ERROR: $e",
                );
              }
            },
          );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.green,
          content: Text(
            "GPS Tracking Started Successfully",
          ),
        ),
      );
    } catch (e) {
      debugPrint("TRACKING ERROR: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text("$e"),
        ),
      );
    }
  }

  Future<void> stopTracking() async {
    await positionStream?.cancel();
    fuelTimer?.cancel();

    setState(() {
      isTracking = false;
      speed = 0;
    });

    await db
        .collection("driver_locations")
        .doc(uid)
        .set({
      "gpsEnabled": false,
      "status": "Offline",
      "updatedAt":
      FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Colors.red,
        content: Text(
          "GPS Tracking Stopped",
        ),
      ),
    );
  }

  @override
  void dispose() {
    positionStream?.cancel();
    fuelTimer?.cancel();
    super.dispose();
  }

  Widget infoCard(
      String title,
      String value,
      IconData icon,
      ) {
    return Card(
      elevation: 4,
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Driver Tracking"),
        centerTitle: true,
      ),
      body: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [
            infoCard(
              "Driver",
              driverName,
              Icons.person,
            ),

            infoCard(
              "Vehicle",
              carName,
              Icons.local_shipping,
            ),

            infoCard(
              "Speed",
              "${speed.toStringAsFixed(0)} km/h",
              Icons.speed,
            ),

            infoCard(
              "Fuel",
              "${fuel.toStringAsFixed(0)} %",
              Icons.local_gas_station,
            ),

            infoCard(
              "Location",
              currentLocation,
              Icons.place,
            ),

            infoCard(
              "GPS Status",
              isTracking
                  ? "ONLINE"
                  : "OFFLINE",
              Icons.location_on,
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                icon: Icon(
                  isTracking
                      ? Icons.stop
                      : Icons.play_arrow,
                ),
                label: Text(
                  isTracking
                      ? "STOP TRACKING"
                      : "START TRACKING",
                ),
                onPressed: isTracking
                    ? stopTracking
                    : startTracking,
              ),
            ),
          ],
        ),
      ),
    );
  }
}