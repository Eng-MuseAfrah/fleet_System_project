import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// SCREENS
import 'DriverStatusScreen.dart';
import 'map_screen.dart';
import 'vehicle_screen.dart';
import 'analytics_screen.dart';
import 'Driver.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final User? user = FirebaseAuth.instance.currentUser;

  // ================= GRID ITEMS =================
  final List<Map<String, dynamic>> items = [
    {
      "title": "DriverStatus",
      "subtitle": "(Drivers)",
      "icon": Icons.drive_eta_rounded,
      "color": Color(0xFF0A6AB8),
    },
    {
      "title": "Map",
      "subtitle": "(Live Tracking)",
      "icon": Icons.map,
      "color": Color(0xFF21797C),
    },
    {
      "title": "Vehicles",
      "subtitle": "(Manage)",
      "icon": Icons.directions_car,
      "color": Color(0xFF0A6AB8),
    },
    {
      "title": "Analytics",
      "subtitle": "(History)",
      "icon": Icons.bar_chart,
      "color": Color(0xFF21797C),
    },
  ];

  // ================= FIREBASE ACTIVITY =================
  Future<void> saveActivity(String action) async {
    if (user == null) return;

    await FirebaseFirestore.instance.collection("activity").add({
      "uid": user!.uid,
      "action": action,
      "time": Timestamp.now(),
    });
  }

  // ================= NAVIGATION =================
  void navigateGrid(BuildContext context, String title) {
    switch (title) {
      case "DriverStatus":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DriverStatusScreen()),
        );
        break;

      case "Map":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => MapScreen()),
        );
        break;

      case "Vehicles":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => VehicleScreen()),
        );
        break;

      case "Analytics":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AnalyticsScreen()),
        );
        break;
    }
  }

  // ================= HOME GRID =================
  Widget homeWidget() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
        ),
        itemBuilder: (context, index) {
          final item = items[index];

          return GestureDetector(
            onTap: () {
              // 🔥 SAVE ACTIVITY TO FIREBASE
              saveActivity(item['title']);

              // NAVIGATE
              navigateGrid(context, item['title']);
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
                border: Border.all(
                  color: item['color'].withOpacity(0.3),
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    item['icon'],
                    size: 45,
                    color: item['color'],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item['title'],
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: item['color'],
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item['subtitle'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ================= PAGES =================
  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      homeWidget(),
      DriverDashboard(),
      ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: AppBar(
        backgroundColor: const Color(0xFF0A6AB8),
        elevation: 0,
        title: const Text("RAADRAAC FMS"),
        centerTitle: true,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0A6AB8),
              Color(0xFF21797C),
              Colors.white,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: pages[_currentIndex],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: const Color(0xFF0A6AB8),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.drive_eta_rounded),
            label: "Driver",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}