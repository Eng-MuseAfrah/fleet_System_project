import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'admin_dashboard.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState
    extends State<SignupScreen> {

  final nameController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  String selectedRole = "driver";

  bool isLoading = false;

  Future<void> register() async {
    setState(() {
      isLoading = true;
    });

    String? result =
    await AuthService()
        .registerUser(
      name: nameController.text.trim(),
      email:
      emailController.text.trim(),
      password:
      passwordController.text.trim(),
      role: selectedRole,
    );

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }

    if (result != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(result),
        ),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>
            AdminDashboard(
              role: selectedRole,
            ),
      ),
    );
  }

  InputDecoration customInput(
      String label) {
    return InputDecoration(
      labelText: label,
      labelStyle:
      const TextStyle(
        color: Colors.white70,
      ),
      filled: true,
      fillColor:
      const Color(0xFF104240),
      border:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(12),
        borderSide:
        BorderSide.none,
      ),
      enabledBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(12),
        borderSide:
        BorderSide.none,
      ),
      focusedBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(12),
        borderSide:
        const BorderSide(
          color:
          Color(0xFF3B82F6),
          width: 2,
        ),
      ),
    );
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3BE480),

      appBar: AppBar(
        backgroundColor:
        const Color(0xFF276FE4),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Create Account",
          style: TextStyle(
            color: Colors.black,
            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(
            20),
        child: Container(
          padding:
          const EdgeInsets.all(
              20),
          decoration:
          BoxDecoration(
            color:
            const Color(
                0xFFF8EEEE),
            borderRadius:
            BorderRadius
                .circular(20),
            boxShadow: const [
              BoxShadow(
                color:
                Colors.black26,
                blurRadius: 12,
                offset:
                Offset(0, 5),
              ),
            ],
          ),

          child: Column(
            children: [

              const Icon(
                Icons.person_add_alt_1,
                size: 80,
                color:
                Color(0xFF3B82F6),
              ),

              const SizedBox(
                  height: 10),

              const Text(
                "Create New Account",
                style: TextStyle(
                  color:
                  Colors.black,
                  fontSize: 24,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(
                  height: 30),

              TextField(
                controller:
                nameController,
                style:
                const TextStyle(
                  color:
                  Colors.white,
                ),
                decoration:
                customInput(
                  "Full Name",
                ),
              ),

              const SizedBox(
                  height: 15),

              TextField(
                controller:
                emailController,
                style:
                const TextStyle(
                  color:
                  Colors.white,
                ),
                decoration:
                customInput(
                  "Email",
                ),
              ),

              const SizedBox(
                  height: 15),

              TextField(
                controller:
                passwordController,
                obscureText: true,
                style:
                const TextStyle(
                  color:
                  Colors.white,
                ),
                decoration:
                customInput(
                  "Password",
                ),
              ),

              const SizedBox(
                  height: 25),

              const Align(
                alignment:
                Alignment
                    .centerLeft,
                child: Text(
                  "Choose Role",
                  style:
                  TextStyle(
                    color:
                    Colors.black,
                    fontSize:
                    18,
                    fontWeight:
                    FontWeight
                        .bold,
                  ),
                ),
              ),

              const SizedBox(
                  height: 10),

              Theme(
                data: Theme.of(
                    context)
                    .copyWith(
                  unselectedWidgetColor:
                  Colors.white70,
                ),
                child: RadioListTile(
                  activeColor:
                  const Color(
                      0xFF3B82F6),
                  value: "driver",
                  groupValue:
                  selectedRole,
                  title:
                  const Text(
                    "Driver",
                    style:
                    TextStyle(
                      color: Colors
                          .black,
                    ),
                  ),
                  onChanged:
                      (value) {
                    setState(() {
                      selectedRole =
                      value!;
                    });
                  },
                ),
              ),

              Theme(
                data: Theme.of(
                    context)
                    .copyWith(
                  unselectedWidgetColor:
                  Colors.white70,
                ),
                child: RadioListTile(
                  activeColor:
                  const Color(
                      0xFF3B82F6),
                  value: "admin",
                  groupValue:
                  selectedRole,
                  title:
                  const Text(
                    "Admin",
                    style:
                    TextStyle(
                      color: Colors
                          .black,
                    ),
                  ),
                  onChanged:
                      (value) {
                    setState(() {
                      selectedRole =
                      value!;
                    });
                  },
                ),
              ),

              const SizedBox(
                  height: 20),

              SizedBox(
                width:
                double.infinity,
                height: 55,
                child:
                ElevatedButton(
                  style:
                  ElevatedButton
                      .styleFrom(
                    backgroundColor:
                    const Color(
                        0xFF3B82F6),
                    foregroundColor:
                    Colors.white,
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                          12),
                    ),
                  ),
                  onPressed:
                  isLoading
                      ? null
                      : register,
                  child: isLoading
                      ? const CircularProgressIndicator(
                    color: Colors
                        .white,
                  )
                      : const Text(
                    "Create Account",
                    style:
                    TextStyle(
                      fontSize:
                      16,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}