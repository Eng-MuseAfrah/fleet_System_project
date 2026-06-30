import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class VehiclesFormScreen extends StatefulWidget {
  const VehiclesFormScreen({super.key});

  @override
  State<VehiclesFormScreen> createState() =>
      _VehiclesFormScreenState();
}

class _VehiclesFormScreenState
    extends State<VehiclesFormScreen> {
  final db = FirebaseFirestore.instance;

  final carName = TextEditingController();
  final carPlate = TextEditingController();
  final driverLicense = TextEditingController();
  final driverNumber = TextEditingController();

  String? selectedDriverUid;
  String? selectedDriverName;

  String get userId =>
      FirebaseAuth.instance.currentUser!.uid;

  Future<void> saveVehicle() async {
    if (selectedDriverUid == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Select a driver first"),
        ),
      );
      return;
    }

    await db.collection('vehicles').add({
      'userId': userId,
      'driverUid': selectedDriverUid,
      'driverName': selectedDriverName,
      'carName': carName.text.trim(),
      'carPlate': carPlate.text.trim(),
      'driverLicense': driverLicense.text.trim(),
      'driverNumber': driverNumber.text.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });

    carName.clear();
    carPlate.clear();
    driverLicense.clear();
    driverNumber.clear();

    setState(() {
      selectedDriverUid = null;
      selectedDriverName = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content:
        Text("Vehicle assigned successfully"),
      ),
    );
  }

  InputDecoration inputStyle(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle:
      const TextStyle(color: Colors.white70),
      filled: true,
      fillColor:
      Colors.white.withOpacity(0.08),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFFFF),
        centerTitle: true,
        title: const Text(
          "Add Vehicle",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF416BE8),
              Color(0xFF3E88DF),
              Color(0xFF00C896),
            ],
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [

                /// ICON
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                    Colors.white.withOpacity(0.12),
                  ),
                  child: const Icon(
                    Icons.directions_car,
                    size: 65,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  "Add Vehicle",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  "Assign vehicle to driver",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 25),

                /// FORM CARD
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius:
                    BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white24,
                    ),
                  ),
                  child: Column(
                    children: [

                      /// DRIVER DROPDOWN
                      StreamBuilder<QuerySnapshot>(
                        stream: FirebaseFirestore.instance
                            .collection('users')
                            .where('role',
                            isEqualTo: 'driver')
                            .snapshots(),
                        builder: (context, snapshot) {
                          if (!snapshot.hasData) {
                            return const CircularProgressIndicator(
                              color: Colors.white,
                            );
                          }

                          final drivers =
                              snapshot.data!.docs;

                          return DropdownButtonFormField<
                              String>(
                            dropdownColor:
                            const Color(0xFF1C2541),
                            value: selectedDriverUid,
                            decoration:
                            inputStyle("Select Driver"),
                            items: drivers.map((doc) {
                              final data = doc.data()
                              as Map<String, dynamic>;

                              return DropdownMenuItem<
                                  String>(
                                value: data['uid'],
                                child: Text(
                                  data['name'] ?? '',
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              final selected =
                              drivers.firstWhere(
                                    (d) => d['uid'] == value,
                              ).data() as Map<String, dynamic>;

                              setState(() {
                                selectedDriverUid = value;
                                selectedDriverName =
                                selected['name'];
                              });
                            },
                          );
                        },
                      ),

                      const SizedBox(height: 15),

                      TextField(
                        controller: carName,
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                        decoration:
                        inputStyle("Car Name"),
                      ),

                      const SizedBox(height: 15),

                      TextField(
                        controller: carPlate,
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                        decoration:
                        inputStyle("Car Plate"),
                      ),

                      const SizedBox(height: 15),

                      TextField(
                        controller: driverLicense,
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                        decoration: inputStyle(
                            "Driver License"),
                      ),

                      const SizedBox(height: 15),

                      TextField(
                        controller: driverNumber,
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                        decoration: inputStyle(
                            "Driver Number"),
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: saveVehicle,
                          style:
                          ElevatedButton.styleFrom(
                            backgroundColor:
                            const Color(0xFF00C896),
                            foregroundColor:
                            Colors.white,
                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(15),
                            ),
                          ),
                          child: const Text(
                            "SAVE VEHICLE",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}