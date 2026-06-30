import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'driverReport_Screen.dart';
import 'map_screen.dart';
import 'vehicles_screen.dart';
import 'DriverTrackingScreen.dart';
import 'driver_profile_screen.dart';
import 'adminProfile_Screen.dart';
import 'adminDriverReports_Screen.dart';
import 'VehicleDriver_Screen.dart';
import 'total_vehicles_screen.dart';
class AdminDashboard extends StatefulWidget {
  final String role;

  const AdminDashboard({
    super.key,
    required this.role,
  });

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int selectedIndex = 0;

  // 🔥 FIREBASE STREAMS
  Stream<int> totalDrivers() {
    return FirebaseFirestore.instance
        .collection('users')
        .where('role', isEqualTo: 'driver')
        .snapshots()
        .map((s) => s.docs.length);
  }

  Stream<int> totalVehicles() {
    return FirebaseFirestore.instance
        .collection('vehicles')
        .snapshots()
        .map((s) => s.docs.length);
  }

  Stream<int> totalTrips() {
    return FirebaseFirestore.instance
        .collection('trips')
        .snapshots()
        .map((s) => s.docs.length);
  }

  // 🔥 PROFESSIONAL CARD WIDGET
  Widget statCard({
    required String title,
    required IconData icon,
    required Stream<int> stream,
    required VoidCallback onTap,
  }) {
    return StreamBuilder<int>(
      stream: stream,
      builder: (context, snapshot) {
        final count = snapshot.data ?? 0;

        return InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Colors.white, Colors.white70],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(2, 4),
                )
              ],
            ),
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 40, color: Colors.blue),
                const SizedBox(height: 10),
                Text(
                  "$count",
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = widget.role == "admin";

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.green],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Scaffold(
          backgroundColor: Colors.transparent,

          // 🔥 APP BAR
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              isAdmin ? "Admin Panel" : "Driver Panel",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
          ),

          // 🔥 BODY
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,

              children: isAdmin
                  ? [
                statCard(
                  title: "Driver Reports",
                  icon: Icons.people,
                  stream: totalDrivers(),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AdminDriverReportsScreen(),
                      ),
                    );
                  },
                ),

                statCard(
                  title: "Tracking",
                  icon: Icons.map,
                  stream: totalDrivers(),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AdminLiveMapScreen(),
                      ),
                    );
                  },
                ),

                statCard(
                  title: "Vehicles",
                  icon: Icons.local_shipping,
                  stream: totalVehicles(),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const VehiclesFormScreen(),
                      ),
                    );
                  },
                ),

                statCard(
                  title: "Total vehicles",
                  icon: Icons.route,
                  stream: totalTrips(),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const  TotalVehiclesScreen(),
                      ),
                    );
                  },
                ),
              ]
                  : [
                statCard(
                  title: "DriverTrackingScreen",
                  icon: Icons.route,
                  stream: totalTrips(),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DriverTrackingScreen(),
                      ),
                    );
                  },
                ),
                statCard(
                  title: "Reports",
                  icon: Icons.route,
                  stream: totalTrips(),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DriverReportScreen(),
                      ),
                    );
                  },
                ),

                statCard(
                  title: "My Vehicles",
                  icon: Icons.local_shipping,
                  stream: totalVehicles(),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>  DriverVehicleScreen(),
                      ),
                    );
                  },
                ),
                statCard(
                  title: "others",
                  icon: Icons.route,
                  stream: totalTrips(),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DriverReportScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          // 🔥 BOTTOM NAV
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: selectedIndex,
            onTap: (i) {
              setState(() => selectedIndex = i);

              if (isAdmin) {
                if (i == 1) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AdminDriverReportsScreen(),
                    ),
                  );
                } else if (i == 2) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AdminProfileScreen(),
                    ),
                  );
                }
              } else {
                if (i == 1) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DriverProfileScreen(),
                    ),
                  );
                }
              }
            },

            items: isAdmin
                ? const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.people),
                label: "Drivers",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Profile",
              ),
            ]
                : const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }
}