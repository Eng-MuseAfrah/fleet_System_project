import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AdminDriverReportsScreen extends StatelessWidget {
  const AdminDriverReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFFFF),
        centerTitle: true,
        title: const Text(
          "Driver Reports",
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
              Color(0xFF3676EF),
              Color(0xFF2490DA),
              Color(0xFF00C896),
            ],
          ),
        ),

        child: Column(
          children: [

            const SizedBox(height: 20),

            /// HEADER
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.12),
              ),
              child: const Icon(
                Icons.report,
                size: 55,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Driver Reports",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Manage all driver issues",
              style: TextStyle(
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 20),

            /// LIST
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('reports')
                    .orderBy('date', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    );
                  }

                  final reports = snapshot.data!.docs;

                  if (reports.isEmpty) {
                    return const Center(
                      child: Text(
                        "No reports yet",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: reports.length,
                    itemBuilder: (context, index) {
                      final data = reports[index];

                      return Container(
                        margin: const EdgeInsets.only(
                            bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.12),
                          borderRadius:
                          BorderRadius.circular(15),
                          border: Border.all(
                            color: Colors.white24,
                          ),
                        ),
                        child: ListTile(
                          leading: const Icon(
                            Icons.report,
                            color: Colors.white,
                          ),

                          title: Text(
                            data['driverEmail'] ?? "No email",
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          subtitle: Text(
                            data['message'] ?? "",
                            style: const TextStyle(
                              color: Colors.white70,
                            ),
                          ),

                          trailing: Container(
                            padding:
                            const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: data['status'] ==
                                  "pending"
                                  ? Colors.orange
                                  : const Color(0xFF00C896),
                              borderRadius:
                              BorderRadius.circular(10),
                            ),
                            child: Text(
                              data['status'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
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
      ),
    );
  }
}