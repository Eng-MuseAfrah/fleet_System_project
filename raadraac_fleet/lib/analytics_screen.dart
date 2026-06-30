import 'package:flutter/material.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  void _showVehicleDetails(BuildContext context, String title, List<Map<String, String>> data) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(title),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];
                return ListTile(
                  leading: const Icon(Icons.local_shipping, color: Colors.blue),
                  title: Text(item['id']!),
                  subtitle: Text(item['value']!),
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue.shade900,
        title: const Text("Analytics Overview"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // TOTAL DISTANCE
            GestureDetector(
              onTap: () {
                _showVehicleDetails(context, "Total Distance per Vehicle", [
                  {"id": "TRK123", "value": "120 KM"},
                  {"id": "TRKABC", "value": "240 KM"},
                  {"id": "TRK999", "value": "180 KM"},
                ]);
              },
              child: const AnalyticsCard(
                title: "Total Distance",
                value: "3 Vehicles",
                icon: Icons.route,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 15),

            // FUEL USAGE
            GestureDetector(
              onTap: () {
                _showVehicleDetails(context, "Fuel Usage per Vehicle", [
                  {"id": "TRK123", "value": "50 L"},
                  {"id": "TRKABC", "value": "120 L"},
                  {"id": "TRK999", "value": "80 L"},
                ]);
              },
              child: const AnalyticsCard(
                title: "Fuel Usage",
                value: "3 Vehicles",
                icon: Icons.local_gas_station,
                color: Colors.orange,
              ),
            ),

            const SizedBox(height: 15),

            // TRIPS
            GestureDetector(
              onTap: () {
                _showVehicleDetails(context, "Trips per Vehicle", [
                  {"id": "TRK123", "value": "15 Trips"},
                  {"id": "TRKABC", "value": "30 Trips"},
                  {"id": "TRK999", "value": "20 Trips"},
                ]);
              },
              child: const AnalyticsCard(
                title: "Trips",
                value: "3 Vehicles",
                icon: Icons.alt_route,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AnalyticsCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const AnalyticsCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),
          child: Icon(icon, color: color),
        ),

        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text(
          value,
          style: TextStyle(color: Colors.grey.shade700),
        ),
      ),
    );
  }
}