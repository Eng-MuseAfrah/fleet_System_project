import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class TotalVehiclesScreen extends StatelessWidget {
  const TotalVehiclesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Total Vehicles"),
        backgroundColor: Colors.green,
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('vehicles')
            .orderBy('createdAt', descending: true)
            .snapshots(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No vehicles found"),
            );
          }

          final vehicles = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: vehicles.length,
            itemBuilder: (context, index) {

              final data = vehicles[index].data()
              as Map<String, dynamic>;

              return Card(
                elevation: 5,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [

                      // 🚗 CAR NAME
                      Text(
                        data['carName'] ?? '',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // 🚘 PLATE
                      Row(
                        children: [
                          const Icon(Icons.directions_car),
                          const SizedBox(width: 8),
                          Text(
                            "Plate: ${data['carPlate'] ?? ''}",
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // 👨 DRIVER NAME
                      Row(
                        children: [
                          const Icon(Icons.person),
                          const SizedBox(width: 8),
                          Text(
                            "Driver: ${data['driverName'] ?? ''}",
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // 📞 PHONE
                      Row(
                        children: [
                          const Icon(Icons.phone),
                          const SizedBox(width: 8),
                          Text(
                            data['driverNumber'] ?? '',
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // 🆔 DRIVER UID
                      Row(
                        children: [
                          const Icon(Icons.badge),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              "UID: ${data['driverUid'] ?? 'Not assigned'}",
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}