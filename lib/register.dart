import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'login.dart';

class Register extends StatefulWidget {
  const Register({Key? key}) : super(key: key);

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _placeController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  Future<void> _registerUser() async {
    if (_formKey.currentState!.validate()) {
      final sh = await SharedPreferences.getInstance();
      String? url = sh.getString("url");
      if (url == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("URL not found in SharedPreferences")),
        );
        return;
      }

      var request = http.MultipartRequest('POST', Uri.parse(url + 'and_register'));
      request.fields['name'] = _nameController.text;
      request.fields['place'] = _placeController.text;
      request.fields['email'] = _emailController.text;
      request.fields['phone'] = _phoneController.text;
      request.fields['password'] = _passwordController.text;

      try {
        var response = await request.send();
        var responseData = await http.Response.fromStream(response);
        print('Response Body: ${responseData.body}'); // Debugging the response

        try {
          var jsonResponse = json.decode(responseData.body);

          if (jsonResponse['status'] == "ok") {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => Login()),
            );
          } else if (jsonResponse['status'] == '300') {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Username already exists")),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Registration failed")),
            );
          }
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Error: Invalid response from server")),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple.shade700, Colors.purple.shade300],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // Semi-transparent overlay for content clarity
          Container(
            color: Colors.black54,
          ),
          // Main content centered
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9), // Light opacity for the card
                  borderRadius: BorderRadius.circular(16.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10.0,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Register',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple.shade800,
                      ),
                    ),
                    SizedBox(height: 20),
                    // Name field
                    _buildTextField(_nameController, "Name", Icons.person, r'^[a-zA-Z]{3,}$', 'Name must contain at least 3 alphabetic characters'),
                    SizedBox(height: 20),
                    // Place field
                    _buildTextField(_placeController, "Place", Icons.location_city_sharp, r'^[a-zA-Z]{3,}$', 'Place must contain at least 3 alphabetic characters'),
                    SizedBox(height: 20),
                    // Phone field
                    _buildTextField(_phoneController, "Phone", Icons.call, r'^[6789]\d{9}$', 'Please enter a valid phone number', keyboardType: TextInputType.phone),
                    SizedBox(height: 20),
                    // Email field
                    _buildTextField(_emailController, "Email", Icons.email, r'^[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,3}$', 'Please enter a valid email'),
                    SizedBox(height: 20),
                    // Password field
                    _buildTextField(_passwordController, "Password", Icons.lock, r'^(?=.*[A-Za-z])(?=.*[a-z])(?=.*[A-Z])(?=.*[!@#$%^&*(),.?":{}|<>]).{8,}$',
                        'Password must include an uppercase letter, a lowercase letter, and a special character', obscureText: true),
                    SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: _registerUser,
                      style: ElevatedButton.styleFrom(
                        primary: Colors.purple,
                        minimumSize: Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      child: Text(
                        'Register',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Login()),
                        );
                      },
                      child: Text(
                        'Already have an account? Login here',
                        style: TextStyle(
                          color: Colors.purple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller,
      String hint,
      IconData icon,
      String pattern,
      String errorMessage, {
        TextInputType keyboardType = TextInputType.text,
        bool obscureText = false,
      }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(),
        icon: Icon(icon, color: Colors.purple),
        contentPadding: EdgeInsets.symmetric(vertical: 18, horizontal: 15),
      ),
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your $hint';
        }
        if (!RegExp(pattern).hasMatch(value)) {
          return errorMessage;
        }
        return null;
      },
    );
  }
}
