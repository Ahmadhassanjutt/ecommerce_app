import 'package:ecommerce_app/screens/bottom_nav.dart';
import 'package:ecommerce_app/screens/signup_screen.dart';
import 'package:ecommerce_app/widget/support_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final _formkey = GlobalKey<FormState>();

  bool isLoading = false;

  Future<void> userLogin() async {
    setState(() {
      isLoading = true;
    });

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.green,
          content: Text("Login Successful"),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BottomNav()),
      );

    } on FirebaseAuthException catch (e) {

      String message = "Something went wrong";

      if (e.code == 'user-not-found') {
        message = "No user found for that email";
      } else if (e.code == 'wrong-password') {
        message = "Wrong password provided";
      } else if (e.code == 'invalid-email') {
        message = "Invalid email format";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text(
            message,
            style: const TextStyle(fontSize: 16),
          ),
        ),
      );

    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Form(
            key: _formkey,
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
                  child: Text("Sign In", style: AppWidget.boldTextStyle()),
                ),

                const SizedBox(height: 20),

                Center(
                  child: Text(
                    "Please enter the details below to continue",
                    style: AppWidget.normalTextStyle(),
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 30),

                Text("Email", style: AppWidget.semiTextStyle()),

                const SizedBox(height: 5),

                TextFormField(
                  controller: emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your email";
                    }
                    if (!value.contains("@")) {
                      return "Enter a valid email";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.email),
                    hintText: "Enter your email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Text("Password", style: AppWidget.semiTextStyle()),

                const SizedBox(height: 5),

                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your password";
                    }
                    if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.lock),
                    hintText: "Enter your password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: const [
                    Text(
                      "Forgot Password?",
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                GestureDetector(
                  onTap: () {
                    if (_formkey.currentState!.validate()) {
                      userLogin(); // ✅ FIXED
                    }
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
                            ? const CircularProgressIndicator(color: Colors.white)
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

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: AppWidget.normalTextStyle(),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        " Sign Up",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
// import 'package:ecommerce_app/screens/bottom_nav.dart';
// import 'package:ecommerce_app/screens/home_screen.dart';
// import 'package:ecommerce_app/screens/signup_screen.dart';
// import 'package:ecommerce_app/widget/support_widget.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   String email = "", password = "";
//
//   TextEditingController emailController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//
//   final _formkey = GlobalKey<FormState>();
//
//   Future<void> userLogin() async {
//     try {
//       await FirebaseAuth.instance.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (context) => BottomNav()),
//       );
//     } on FirebaseAuthException catch (e) {
//       if (e.code == 'user-not-found') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             backgroundColor: Colors.redAccent,
//             content: Text(
//               "No user found for that email.",
//               style: TextStyle(fontSize: 20),
//             ),
//           ),
//         );
//       } else if (e.code == 'wrong-password') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             backgroundColor: Colors.redAccent,
//             content: Text(
//               "Wrong password provided for that user.",
//               style: TextStyle(fontSize: 20),
//             ),
//           ),
//         );
//       }
//     } catch(e){
//       print(e);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // backgroundColor: Color(0xfff2f2f2),
//       body: SingleChildScrollView(
//         child: Container(
//           margin: const EdgeInsets.only(
//             top: 40,
//             right: 20,
//             left: 20,
//             bottom: 40,
//           ),
//           child: Form(
//            key: _formkey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Center(
//                   child: Image.asset(
//                     "assets/images/login.png",
//                     height: 200,
//                     width: 200,
//                   ),
//                 ),
//                 Center(
//                   child: Text("Sign In", style: AppWidget.boldTextStyle()),
//                 ),
//                 SizedBox(height: 20),
//                 Center(
//                   child: Text(
//                     "Please enter the details below to\n                      continue",
//                     style: AppWidget.normalTextStyle(),
//                   ),
//                 ),
//                 SizedBox(height: 30),
//                 Text("Email", style: AppWidget.semiTextStyle()),
//                 TextFormField(
//                   controller: emailController,
//                   validator: (value) {
//                     if (value!.isEmpty) {
//                       return "Please enter your email";
//                     }
//                     return null;
//                   },
//                   decoration: InputDecoration(
//                     prefixIcon: Icon(Icons.email),
//                     hintText: "Enter your email",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 Text("Password", style: AppWidget.semiTextStyle()),
//                 TextFormField(
//                   controller: passwordController,
//                   validator: (value) {
//                     if (value!.isEmpty) {
//                       return "Please enter your email";
//                     }
//                     return null;
//
//                   },
//                   obscureText: true,
//                   decoration: InputDecoration(
//                     prefixIcon: Icon(Icons.lock),
//                     hintText: "Enter your password",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Text(
//                       "Forgot Password?",
//                       style: TextStyle(
//                         color: Colors.green,
//                         fontSize: 18,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 30),
//                 GestureDetector(
//                     onTap: (){
//                       if(_formkey.currentState!.validate()){
//                         setState(() {
//                           email = emailController.text;
//                           password = passwordController.text;
//                         });
//                         userLogin();
//                       }
//                     },
//                   child: Center(
//                     child: Container(
//                       width: MediaQuery.of(context).size.width / 2,
//                       padding: EdgeInsets.all(18),
//                       decoration: BoxDecoration(
//                         color: Colors.green,
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Center(
//                         child: Text(
//                           "LOGIN",
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "Don't have an account?",
//                       style: AppWidget.normalTextStyle(),
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => SignupScreen(),
//                           ),
//                         );
//                       },
//                       child: Text(
//                         " Sign Up",
//                         style: TextStyle(
//                           color: Colors.green,
//                           fontSize: 18,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
