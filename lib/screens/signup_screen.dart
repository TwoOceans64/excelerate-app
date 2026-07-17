import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  String? email, password, confirmPassword;
  String? _selectedCountryCode = '+27'; // default South Africa
  final TextEditingController _phoneController = TextEditingController();

  // Example list of codes across continents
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
                      // Excelerate logo at the top
                      Image.asset(
                        'assets/images/excelerate_logo.png',
                        height: 80,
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
                        decoration: const InputDecoration(
                          labelText: "Password",
                        ),
                        obscureText: true,
                        onSaved: (value) => password = value,
                        validator: (value) =>
                            value!.length < 6 ? 'Password too short' : null,
                      ),
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: "Confirm Password",
                        ),
                        obscureText: true,
                        onSaved: (value) => confirmPassword = value,
                        validator: (value) =>
                            value != password ? 'Passwords do not match' : null,
                      ),
                      const SizedBox(height: 16),

                      // Country code dropdown (use initialValue instead of value)
                      DropdownButtonFormField<String>(
                        initialValue: _selectedCountryCode,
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

                      // Phone number field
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

                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _formKey.currentState!.save();
                            final phoneNumber =
                                '$_selectedCountryCode ${_phoneController.text}';
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Signing up with $phoneNumber...',
                                ),
                              ),
                            );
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
