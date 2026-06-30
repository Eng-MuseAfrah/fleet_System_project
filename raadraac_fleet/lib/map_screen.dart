import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final CollectionReference vehiclesRef =
  FirebaseFirestore.instance.collection("vehicles");

  Timer? timer;
  final Random random = Random();

  @override
  void initState() {
    super.initState();

    // 🔥 FAKE GPS UPDATE EVERY 5 SECONDS
    timer = Timer.periodic(const Duration(seconds: 5), (_) {
      updateFakeLocations();
    });
  }

  Future<void> updateFakeLocations() async {
    final snapshot = await vehiclesRef.get();

    for (var doc in snapshot.docs) {
      double baseLat = 2.0469;
      double baseLng = 45.3182;

      double newLat = baseLat + random.nextDouble() * 0.01;
      double newLng = baseLng + random.nextDouble() * 0.01;

      await vehiclesRef.doc(doc.id).update({
        "lat": newLat,
        "lng": newLng,
      });
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Tracking"),
        centerTitle: true,
      ),

      body: Column(
        children: [
          // 🗺 MAP PLACEHOLDER
          Container(
            height: 250,
            width: double.infinity,
            color: Colors.grey.shade300,
            child: const Center(
              child: Text(
                "Google Map will be here (Google Maps later)",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // 🚗 LIVE VEHICLES FROM FIREBASE
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: vehiclesRef.snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final docs = snapshot.data!.docs;

                if (docs.isEmpty) {
                  return const Center(child: Text("No Vehicles Found"));
                }

                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    var doc = docs[index];

                    double? lat = doc['lat'];
                    double? lng = doc['lng'];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        leading: const Icon(
                          Icons.local_shipping,
                          color: Colors.blue,
                        ),

                        title: Text(
                          doc['plateNumber'] ?? "Unknown",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                        subtitle: Text(
                          "Driver: ${doc['driver']}\nLat: ${lat?.toStringAsFixed(4) ?? 'N/A'} | Lng: ${lng?.toStringAsFixed(4) ?? 'N/A'}",
                        ),

                        trailing: Icon(
                          Icons.circle,
                          color: doc['isActive'] == true
                              ? Colors.green
                              : Colors.red,
                          size: 14,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}