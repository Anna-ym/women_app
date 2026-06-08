import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:women_app/location.dart';
import 'package:women_app/register.dart';

import 'mainpage.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();
  bool _isPasswordVisible = false; // Password visibility toggle
  bool _userNotFound = false; // Flag to track user not found error

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
        return false;
      },
      child: Scaffold(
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
                        'Login',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple.shade800,
                        ),
                      ),
                      SizedBox(height: 20),
                      // Username field
                      TextFormField(
                        controller: _username,
                        decoration: InputDecoration(
                          hintText: 'Enter Username',
                          border: OutlineInputBorder(),
                          icon: Icon(Icons.person, color: Colors.purple),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.purple, width: 2.0),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.purple.shade300, width: 1.0),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      // Password field
                      TextFormField(
                        controller: _password,
                        decoration: InputDecoration(
                          hintText: 'Enter Password',
                          border: OutlineInputBorder(),
                          icon: Icon(Icons.lock, color: Colors.purple),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isPasswordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.purple,
                            ),
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible = !_isPasswordVisible;
                              });
                            },
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.purple, width: 2.0),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.purple.shade300, width: 1.0),
                          ),
                        ),
                        obscureText: !_isPasswordVisible,
                      ),
                      SizedBox(height: 20),
                      // Display "No user found" error if needed
                      if (_userNotFound)
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(
                            'No user found',
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ElevatedButton(
                        onPressed: () async {
                          final sh = await SharedPreferences.getInstance();
                          String username = _username.text.trim();
                          String password = _password.text.trim();

                          // Ensure credentials are not empty
                          if (username.isEmpty || password.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Please enter both username and password')),
                            );
                            return;
                          }

                          // Retrieve and confirm the base URL
                          String? baseUrl = sh.getString("url");
                          if (baseUrl == null || baseUrl.isEmpty) {
                            print("URL not set in SharedPreferences");
                            return;
                          }

                          String url = baseUrl + "logincode";
                          print("Sending login request to: $url");

                          try {
                            // Perform the login request
                            var response = await http.post(Uri.parse(url), body: {
                              'username': username,
                              'password': password,
                            });

                            if (response.statusCode == 200) {
                              var jsonData = json.decode(response.body);
                              String status = jsonData['status'];
                              if (status == "ok") {
                                String lid = jsonData['lid'].toString();
                                String type = jsonData['type'].toString();

                                // Save the user ID to SharedPreferences
                                sh.setString("lid", lid);
                                if (type == 'user') {
                                  // Navigate to User HomePage if login is successful
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => LocationUpdateApp()),
                                  );
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => HomeScreen()),
                                  );
                                } else {
                                  print("Invalid user type: $type");
                                }
                              } else {
                                print("Login failed: $status");
                                setState(() {
                                  _userNotFound = true; // Set to true if no user is found
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Invalid login credentials')),
                                );
                              }
                            } else {
                              print("Server error: ${response.statusCode}");
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Server error, please try again later')),
                              );
                            }
                          } catch (e) {
                            print("Error during login request: $e");
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Network error, please try again later')),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          primary: Colors.purple,
                          minimumSize: Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: Text(
                          'Login',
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
                            MaterialPageRoute(builder: (context) => Register()),
                          );
                        },
                        child: Text(
                          'Click here to register',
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
      ),
    );
  }
}
