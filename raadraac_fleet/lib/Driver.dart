import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DriverDashboard extends StatelessWidget {
  const DriverDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),

        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Text("Driver Dashboard"),
          centerTitle: true,

          bottom: const TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.person),
                text: "Profile",
              ),
              Tab(
                icon: Icon(Icons.assignment),
                text: "Reports",
              ),
            ],
          ),
        ),

        body: const TabBarView(
          children: [
            ProfileTab(),
            ReportsTab(),
          ],
        ),
      ),
    );
  }
}

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  String name = "Loading...";
  String email = "Loading...";

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) return;

      final doc = await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .get();

      if (doc.exists) {
        setState(() {
          name = doc.data()?['name'] ?? 'No Name';
          email = doc.data()?['email'] ?? '';
        });
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.blue,
            child: Icon(
              Icons.person,
              size: 50,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            name,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            email,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 20),

          buildInfoCard(
            Icons.badge,
            "Driver ID",
            "DR001",
          ),

          buildInfoCard(
            Icons.phone,
            "Phone",
            "615xxxxxx",
          ),

          buildInfoCard(
            Icons.directions_car,
            "Vehicle Number",
            "TRK101",
          ),

          buildInfoCard(
            Icons.local_shipping,
            "Vehicle Type",
            "Truck",
          ),
        ],
      ),
    );
  }
}

class ReportsTab extends StatelessWidget {
  const ReportsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      padding: const EdgeInsets.all(16),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,

      children: [

        reportCard(
          Icons.location_on,
          "Send Location",
          Colors.red,
        ),

        reportCard(
          Icons.play_circle_fill,
          "Start Trip",
          Colors.green,
        ),

        reportCard(
          Icons.stop_circle,
          "End Trip",
          Colors.orange,
        ),

        reportCard(
          Icons.local_gas_station,
          "Fuel Request",
          Colors.blue,
        ),

        reportCard(
          Icons.assignment,
          "Submit Report",
          Colors.purple,
        ),
      ],
    );
  }
}

Widget buildInfoCard(
    IconData icon,
    String title,
    String value,
    ) {
  return Card(
    child: ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      subtitle: Text(value),
    ),
  );
}

Widget reportCard(
    IconData icon,
    String title,
    Color color,
    ) {
  return Card(
    elevation: 4,
    child: InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {},

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Icon(
            icon,
            size: 50,
            color: color,
          ),

          const SizedBox(height: 10),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}