import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class VehicleScreen extends StatefulWidget {
  const VehicleScreen({super.key});

  @override
  State<VehicleScreen> createState() => _VehicleScreenState();
}

class _VehicleScreenState extends State<VehicleScreen> {
  final CollectionReference vehiclesRef =
  FirebaseFirestore.instance.collection("vehicles");

  final _formKey = GlobalKey<FormState>();

  final fullName = TextEditingController();
  final phone = TextEditingController();
  final driverId = TextEditingController();
  final vehicleNumber = TextEditingController();
  final vehicleType = TextEditingController();

  String? editingId;
  bool isLoading = false;

  // ================= CLEAR FORM =================
  void clear() {
    fullName.clear();
    phone.clear();
    driverId.clear();
    vehicleNumber.clear();
    vehicleType.clear();
    editingId = null;
  }

  // ================= DUPLICATE CHECK =================
  Future<bool> isDuplicate() async {
    final d1 = await vehiclesRef
        .where("driverId", isEqualTo: driverId.text.trim())
        .get();

    final d2 = await vehiclesRef
        .where("vehicleNumber", isEqualTo: vehicleNumber.text.trim())
        .get();

    return d1.docs.isNotEmpty || d2.docs.isNotEmpty;
  }

  // ================= SAVE / UPDATE =================
  Future<void> save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      // 🔒 ONLY CHECK DUPLICATE WHEN ADDING
      if (editingId == null) {
        bool exists = await isDuplicate();

        if (exists) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("❌ Already registered (Duplicate found)"),
              backgroundColor: Colors.red,
            ),
          );

          setState(() => isLoading = false);
          return;
        }
      }
      final user = FirebaseAuth.instance.currentUser;

      final data = {
        "userId": user!.uid,
        "fullName": fullName.text.trim(),
        "phone": phone.text.trim(),
        "driverId": driverId.text.trim(),
        "vehicleNumber": vehicleNumber.text.trim(),
        "vehicleType": vehicleType.text.trim(),
        "createdAt": Timestamp.now(),
      };

      if (editingId == null) {
        await vehiclesRef.add(data);
      } else {
        await vehiclesRef.doc(editingId).update(data);
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("✅ Saved Successfully"),
          backgroundColor: Colors.green,
        ),
      );

      clear();
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("❌ Error: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }

    setState(() => isLoading = false);
  }

  // ================= OPEN FORM =================
  void openForm({Map<String, dynamic>? data, String? id}) {
    if (data != null) {
      editingId = id;
      fullName.text = data['fullName'] ?? '';
      phone.text = data['phone'] ?? '';
      driverId.text = data['driverId'] ?? '';
      vehicleNumber.text = data['vehicleNumber'] ?? '';
      vehicleType.text = data['vehicleType'] ?? '';
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 20,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: const [
                    Icon(Icons.local_shipping, color: Colors.blue),
                    SizedBox(width: 10),
                    Text(
                      "Vehicle Registration",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                buildField(fullName, "Full Name", Icons.person),
                buildField(phone, "Phone", Icons.phone),
                buildField(driverId, "Driver ID", Icons.badge),
                buildField(vehicleNumber, "Vehicle Number", Icons.directions_car),
                buildField(vehicleType, "Vehicle Type", Icons.category),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: isLoading ? null : save,
                    icon: isLoading
                        ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : Icon(editingId == null ? Icons.save : Icons.update),
                    label: Text(
                      isLoading
                          ? "Saving..."
                          : (editingId == null ? "SAVE" : "UPDATE"),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  // ================= INPUT FIELD =================
  Widget buildField(
      TextEditingController controller, String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        controller: controller,
        validator: (v) => v!.isEmpty ? "$label required" : null,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.blue),
          labelText: label,
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  // ================= DELETE =================
  void delete(String id) async {
    try {
      await vehiclesRef.doc(id).delete();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("🗑 Deleted Successfully"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("❌ Delete Error: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        title: const Text("Vehicle Manager"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () => openForm(),
        child: const Icon(Icons.add),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: vehiclesRef.snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text("No Data Found"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: docs.length,
            itemBuilder: (context, i) {
              var d = docs[i].data() as Map<String, dynamic>;

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: const LinearGradient(
                    colors: [Colors.white, Color(0xFFE3F2FD)],
                  ),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 5),
                  ],
                ),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: Icon(Icons.person, color: Colors.white),
                  ),

                  title: Text(
                    d['fullName'] ?? '',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Text(
                    "🚗 ${d['vehicleNumber']}  |  📱 ${d['phone']}",
                  ),

                  trailing: Wrap(
                    spacing: 5,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () =>
                            openForm(data: d, id: docs[i].id),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => delete(docs[i].id),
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