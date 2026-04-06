import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/Admin/home_admin.dart';
import 'package:flutter/material.dart';
import '../widget/support_widget.dart';

class AdminLogin extends StatefulWidget {
  const AdminLogin({super.key});

  @override
  State<AdminLogin> createState() => _AdminLoginState();
}

class _AdminLoginState extends State<AdminLogin> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController userPasswordController = TextEditingController();

  bool isLoading = false; // ✅ LOADER

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(
            top: 50,
            right: 20,
            left: 20,
            bottom: 40,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  "assets/images/login.png",
                  height: 200,
                  width: 200,
                ),
              ),

              Center(
                child: Text("Admin Panel", style: AppWidget.boldTextStyle()),
              ),

              const SizedBox(height: 40),

              /// USERNAME
              Text("Username", style: AppWidget.semiTextStyle()),
              TextFormField(
                controller: userNameController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.person),
                  hintText: "Enter your username",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              /// PASSWORD
              Text("Password", style: AppWidget.semiTextStyle()),
              TextFormField(
                controller: userPasswordController,
                obscureText: true,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.lock),
                  hintText: "Enter your password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              /// BUTTON WITH LOADER
              GestureDetector(
                onTap: () {
                  loginAdmin(); // ✅ FIXED
                },
                child: Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width / 2,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: isLoading
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                          : const Text(
                        "LOGIN",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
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

  /// ✅ FIXED LOGIN FUNCTION
  Future<void> loginAdmin() async {
    setState(() {
      isLoading = true;
    });

    try {
      QuerySnapshot snapshot =
      await FirebaseFirestore.instance.collection("Admin").get();

      bool isFound = false;

      for (var result in snapshot.docs) {
        if (result["username"] == userNameController.text.trim() &&
            result["password"] == userPasswordController.text.trim()) {

          isFound = true;

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeAdmin()),
          );
          break;
        }
      }

      if (!isFound) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Invalid username or password"),
          ),
        );
      }

    } catch (e) {
      print(e);
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    userNameController.dispose();
    userPasswordController.dispose();
    super.dispose();
  }
}