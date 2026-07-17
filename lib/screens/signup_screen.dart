import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'package:my_first_app/screens/learner/program_listing.dart';
import 'package:my_first_app/screens/admin/dashboard_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  String? email;
  String? _selectedCountryCode = '+27'; // default South Africa
  String _selectedRole = 'Learner'; // default role

  final List<Map<String, String>> _countryCodes = [
    {'name': 'South Africa', 'code': '+27'},
    {'name': 'Nigeria', 'code': '+234'},
    {'name': 'Kenya', 'code': '+254'},
    {'name': 'India', 'code': '+91'},
    {'name': 'Indonesia', 'code': '+62'},
    {'name': 'China', 'code': '+86'},
    {'name': 'Japan', 'code': '+81'},
    {'name': 'United States', 'code': '+1'},
    {'name': 'United Kingdom', 'code': '+44'},
    {'name': 'Germany', 'code': '+49'},
    {'name': 'Brazil', 'code': '+55'},
    {'name': 'Australia', 'code': '+61'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Excelerate styled logo
                      Column(
                        children: [
                          Text(
                            "Excelerate",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 30,
                                height: 4,
                                color: Colors.deepPurple,
                              ),
                              const SizedBox(width: 6),
                              Container(
                                width: 30,
                                height: 4,
                                color: Colors.purpleAccent,
                              ),
                              const SizedBox(width: 6),
                              Container(
                                width: 30,
                                height: 4,
                                color: Colors.blueAccent,
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      const Text(
                        "Create Account",
                        style: TextStyle(fontSize: 20),
                      ),

                      TextFormField(
                        decoration: const InputDecoration(labelText: "Email"),
                        onSaved: (value) => email = value,
                        validator: (value) =>
                            value!.isEmpty ? 'Please enter your email' : null,
                      ),
                      TextFormField(
                        controller: _passwordController,
                        decoration: const InputDecoration(
                          labelText: "Password",
                        ),
                        obscureText: true,
                        validator: (value) =>
                            value!.length < 6 ? 'Password too short' : null,
                      ),
                      TextFormField(
                        controller: _confirmController,
                        decoration: const InputDecoration(
                          labelText: "Confirm Password",
                        ),
                        obscureText: true,
                        validator: (value) => value != _passwordController.text
                            ? 'Passwords do not match'
                            : null,
                      ),
                      const SizedBox(height: 16),

                      DropdownButtonFormField<String>(
                        value: _selectedCountryCode, // ✅ fixed
                        decoration: const InputDecoration(
                          labelText: "Country Code",
                          border: OutlineInputBorder(),
                        ),
                        items: _countryCodes.map((country) {
                          return DropdownMenuItem<String>(
                            value: country['code'],
                            child: Text(
                              "${country['name']} (${country['code']})",
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedCountryCode = value;
                          });
                        },
                      ),
                      const SizedBox(height: 16),

                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: "Phone Number",
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) => value!.isEmpty
                            ? 'Please enter your phone number'
                            : null,
                      ),
                      const SizedBox(height: 16),

                      // Role selection
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Radio<String>(
                            value: 'Learner',
                            groupValue: _selectedRole,
                            onChanged: (value) {
                              setState(() {
                                _selectedRole = value!;
                              });
                            },
                          ),
                          const Text("Learner"),
                          Radio<String>(
                            value: 'Admin',
                            groupValue: _selectedRole,
                            onChanged: (value) {
                              setState(() {
                                _selectedRole = value!;
                              });
                            },
                          ),
                          const Text("Admin"),
                        ],
                      ),

                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _formKey.currentState!.save();
                            final phoneNumber =
                                '$_selectedCountryCode ${_phoneController.text}';
                            debugPrint("User phone: $phoneNumber");
                            // Navigate based on role
                            if (_selectedRole == 'Learner') {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      LearnerProgramListingScreen(
                                        phoneNumber: phoneNumber,
                                      ),
                                ),
                              );
                            } else {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const AdminDashboardScreen(),
                                ),
                              );
                            }
                          }
                        },
                        child: const Text("Sign Up"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
