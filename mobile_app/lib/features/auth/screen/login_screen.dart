import 'package:flutter/material.dart';
import 'package:mobile_app/features/auth/screen/forgot_password_screen.dart';
import 'package:mobile_app/features/auth/screen/register_screen.dart';
import 'package:provider/provider.dart';

import '../provider/auth_provider.dart';

import '../../product/screen/home_screen.dart';
import 'package:mobile_app/features/staff/screen/StaffHomeScreen.dart';
import 'package:mobile_app/features/manager/screen/manager_home_screen.dart';

// PART 2 sẽ import
// import 'register_screen.dart';
// import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  bool obscurePassword = true;

  bool rememberMe = false;

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    phoneController.dispose();

    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,

                children: [
                  const SizedBox(height: 20),

                  const CircleAvatar(
                    radius: 55,

                    backgroundColor: Colors.blue,

                    child: Icon(Icons.store, size: 60, color: Colors.white),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Convenience Store",

                    textAlign: TextAlign.center,

                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Welcome Back",

                    textAlign: TextAlign.center,

                    style: TextStyle(color: Colors.grey.shade700, fontSize: 18),
                  ),

                  const SizedBox(height: 35),

                  TextFormField(
                    controller: phoneController,

                    keyboardType: TextInputType.phone,

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter phone number";
                      }

                      return null;
                    },

                    decoration: InputDecoration(
                      labelText: "Phone Number",

                      prefixIcon: const Icon(Icons.phone),

                      filled: true,

                      fillColor: Colors.white,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),

                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  TextFormField(
                    controller: passwordController,

                    obscureText: obscurePassword,

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter password";
                      }

                      if (value.length < 6) {
                        return "Password must be at least 6 characters";
                      }

                      return null;
                    },

                    decoration: InputDecoration(
                      labelText: "Password",

                      prefixIcon: const Icon(Icons.lock),

                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            obscurePassword = !obscurePassword;
                          });
                        },

                        icon: Icon(
                          obscurePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                      ),

                      filled: true,

                      fillColor: Colors.white,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),

                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Checkbox(
                        value: rememberMe,

                        onChanged: (value) {
                          setState(() {
                            rememberMe = value ?? false;
                          });
                        },
                      ),

                      const Text("Remember me"),

                      const Spacer(),

                      TextButton(
                        onPressed: () {
                          // PART 4

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ForgotPasswordScreen(),
                            ),
                          );
                        },

                        child: const Text(
                          "Forgot Password?",

                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    height: 55,

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,

                        foregroundColor: Colors.white,

                        elevation: 5,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),

                      onPressed: authProvider.isLoading
                          ? null
                          : () async {
                              if (!_formKey.currentState!.validate()) {
                                return;
                              }

                              bool success = await authProvider.login(
                                phoneController.text.trim(),

                                passwordController.text,
                              );

                              if (!mounted) return;

                              if (success) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    backgroundColor: Colors.green,

                                    content: Text("Login Successfully"),
                                  ),
                                );

                                if (authProvider.role == "Customer") {
                                  Navigator.pushReplacement(
                                    context,

                                    MaterialPageRoute(
                                      builder: (_) => const HomeScreen(),
                                    ),
                                  );
                                } else if (authProvider.role == "Staff") {
                                  Navigator.pushReplacement(
                                    context,

                                    MaterialPageRoute(
                                      builder: (_) => const StaffHomeScreen(),
                                    ),
                                  );
                                } else if (authProvider.role == "Manager") {
                                  Navigator.pushReplacement(
                                    context,

                                    MaterialPageRoute(
                                      builder: (_) => const ManagerHomeScreen(),
                                    ),
                                  );
                                }
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    backgroundColor: Colors.red,

                                    content: Text(
                                      "Phone number or password is incorrect",
                                    ),
                                  ),
                                );
                              }
                            },

                      child: authProvider.isLoading
                          ? const SizedBox(
                              height: 25,

                              width: 25,

                              child: CircularProgressIndicator(
                                strokeWidth: 3,

                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              "LOGIN",

                              style: TextStyle(
                                fontSize: 18,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    children: [
                      Expanded(child: Divider(color: Colors.grey.shade400)),

                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),

                        child: Text("OR"),
                      ),

                      Expanded(child: Divider(color: Colors.grey.shade400)),
                    ],
                  ),

                  const SizedBox(height: 25),

                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(55),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    onPressed: () {
                      // PART 3

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RegisterScreen(),
                        ),
                      );
                    },

                    child: const Text(
                      "CREATE NEW ACCOUNT",

                      style: TextStyle(
                        fontSize: 16,

                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
