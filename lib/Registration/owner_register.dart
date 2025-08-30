import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../Login/owner_login.dart';

class OwnerRegistrationPage extends StatefulWidget {
  const OwnerRegistrationPage({super.key});

  @override
  State<OwnerRegistrationPage> createState() => _OwnerRegistrationPageState();
}

class _OwnerRegistrationPageState extends State<OwnerRegistrationPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _hotelNameController = TextEditingController();
  final TextEditingController _hotelLocationController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  File? _selectedImage; // Store the selected image

  // Function to pick an image from the gallery
  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text("Hotel Owner Register"),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Logo
                Image.asset('assets/hotelwala_logo.png', height: 80),
                const SizedBox(height: 10),

                // Registration Form Box
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "Hotel Owner Register",
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 15),

                      // Full Name
                      _buildRoundedOutlinedButton("Full Name", _nameController, Icons.person),
                      const SizedBox(height: 10),

                      // Hotel Name
                      _buildRoundedOutlinedButton("Hotel Name", _hotelNameController, Icons.house),
                      const SizedBox(height: 10),

                      // Hotel Location
                      _buildRoundedOutlinedButton("Hotel Location", _hotelLocationController, Icons.location_on),
                      const SizedBox(height: 10),

                      // Mobile Number
                      _buildRoundedOutlinedButton("Mobile No", _mobileController, Icons.phone, isNumber: true),
                      const SizedBox(height: 10),

                      // Password
                      _buildRoundedOutlinedButton("Password", _passwordController, Icons.lock, isPassword: true),
                      const SizedBox(height: 10),

                      // Confirm Password
                      _buildRoundedOutlinedButton("Confirm Password", _confirmPasswordController, Icons.lock, isPassword: true),
                      const SizedBox(height: 15),

                      // Image Picker Section
                      Column(
                        children: [
                          // Show selected image preview
                          _selectedImage != null
                              ? ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.file(_selectedImage!, height: 150),
                          )
                              : const SizedBox(),

                          const SizedBox(height: 10),

                          // Browse Image Button
                          ElevatedButton(
                            onPressed: _pickImage,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30), // Fully rounded
                              ),
                              minimumSize: const Size(double.infinity, 50),
                            ),
                            child: const Text("Browse Hotel Images", style: TextStyle(fontSize: 16, color: Colors.white)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Register Now Button
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Hotel Owner registered successfully!")),
                            );
                            // Implement registration logic here
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30), // Fully rounded
                          ),
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        child: const Text("Register Now", style: TextStyle(fontSize: 18, color: Colors.white)),
                      ),
                      const SizedBox(height: 10),

                      // Already have an account? Login
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const OwnerLoginPage()),
                          );
                        },
                        child: const Text(
                          "Already have an account? Login",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.orange),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper function to create a rounded outlined button
  Widget _buildRoundedOutlinedButton(String label, TextEditingController controller, IconData icon, {bool isNumber = false, bool isPassword = false}) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.phone : TextInputType.text,
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.orange),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30), // Fully rounded
          borderSide: const BorderSide(color: Colors.black), // Black outline
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30), // Fully rounded
          borderSide: const BorderSide(color: Colors.black), // Black outline
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30), // Fully rounded
          borderSide: const BorderSide(color: Colors.black, width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please enter your $label";
        }
        if (isNumber && value.length != 10) {
          return "Enter a valid 10-digit number";
        }
        if (isPassword && value.length < 6) {
          return "Password must be at least 6 characters";
        }
        return null;
      },
    );
  }
}
