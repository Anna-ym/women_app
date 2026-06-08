import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'login.dart';
import 'mainpage.dart';

class safearrival extends StatefulWidget {
  const safearrival({Key? key}) : super(key: key);

  @override
  State<safearrival> createState() => _safearrivalState();
}

class _safearrivalState extends State<safearrival> {
  final TextEditingController _notificationController = TextEditingController();


  // File? _imageFile;
  //
  final _formKey = GlobalKey<FormState>();
  //
  // Future<void> _pickImage() async {
  //   final ImagePicker _picker = ImagePicker();
  //   final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
  //   if (pickedFile != null) {
  //     setState(() {
  //       _imageFile = File(pickedFile.path);
  //     });
  //   }
  // }
  //
  Future<void> _safearrivalUser() async {
    if (_formKey.currentState!.validate()) {
      // if (_imageFile == null) {
      //   ScaffoldMessenger.of(context).showSnackBar(
      //     SnackBar(content: Text("Please select an image")),
      //   );
      //   return;
      // }

      final sh = await SharedPreferences.getInstance();
      String? url = sh.getString("url");
      String? lid = sh.getString("lid").toString();
      if (url == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("URL not found in SharedPreferences")),
        );
        return;
      }

      var request = http.MultipartRequest('POST', Uri.parse(url+'safearrival'));
      request.fields['ntext'] = _notificationController.text;
      request.fields['lid'] = sh.getString("lid").toString();




      try {
        var response = await request.send();
        var responseData = await http.Response.fromStream(response);
        print('Response Body: ${responseData.body}'); // Debugging the response

        try {
          var jsonResponse = json.decode(responseData.body);

          if (jsonResponse['status'] == "ok") {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
          }  else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("failed")),
            );
          }
        } catch (e) {
          // Handle non-JSON responses (likely HTML)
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
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.purple,
          title: Text('SAFE ARRIVAL'),
        ),
        body: Padding(
          padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [


                  SizedBox(height: 20),
                  _buildTextField(_notificationController, "Text", Icons.text_format, r'^[a-zA-Z\s]{3,}$', 'Must contain at least 3 alphabetic characters or spaces'),

                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _safearrivalUser,
                    child: Text('Send'),
                  ),
                ],
              ),
            ),
          ),
        ),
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
        icon: Icon(icon),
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
