import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:women_app/mainpage.dart';

import 'feedback.dart';

class RatingPage extends StatefulWidget {
  final String workerId; // Accept workerId as a named parameter

  RatingPage({Key? key, required this.workerId}) : super(key: key); // Modify constructor

  @override
  _RatingPageState createState() => _RatingPageState();
}

class _RatingPageState extends State<RatingPage> {
  double _rating = 0; // Store rating as a double value (for decimal support)
  final _formKey = GlobalKey<FormState>();
  TextEditingController feedbackController = TextEditingController(); // Controller for the feedback input

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text("SEND FEEDBACK"),
          backgroundColor: Colors.purple,
        ),
        body: Form(
          key: _formKey,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const SizedBox(height: 20),
                RatingBar.builder(
                  initialRating: _rating,
                  minRating: 0,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemSize: 40,
                  itemBuilder: (context, _) => const Icon(
                    Icons.star,
                    color: Colors.amber,
                  ),
                  onRatingUpdate: (rating) {
                    setState(() {
                      _rating = rating; // Update the rating state
                    });
                  },
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: TextFormField(
                    controller: feedbackController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      labelText: "Feedback",
                      prefixIcon: const Icon(Icons.feedback),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter feedback.";
                      }
                      return null;
                    },
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      sendRating(); // Call the function to send the rating
                    }
                  },
                  child: const Text('Send'),
                  style: ElevatedButton.styleFrom(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void sendRating() async {
    final String workerId = widget.workerId;  // Access the workerId passed to this page
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? url = prefs.getString("url").toString(); // Base URL from SharedPreferences
    String? userId = prefs.getString("lid"); // Retrieve user_id

    if (userId == null) {
      Fluttertoast.showToast(msg: "User ID not found.");
      return;
    }

    try {
      var response = await http.post(
        Uri.parse(url + "add_feedback"), // Your backend endpoint for sending rating
        body: {
          'lid': userId,
          // 'worker_id': workerId,
          'frate': _rating.toString(), // Send the rating value
          'ftext': feedbackController.text.trim(), // Send the review (feedback)
        },
      );

      // Debugging: Print response for further analysis
      print("Response Status: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        if (data['status'] == 'ok') {
          Fluttertoast.showToast(msg: "Rating sent successfully.");
          Navigator.push(context, MaterialPageRoute(builder: (context)=>ViewFeedbacks()));
        } else {
          Fluttertoast.showToast(msg: "Failed to send rating: ${data['message'] ?? 'Unknown error'}");
        }
      } else {
        Fluttertoast.showToast(msg: "Failed to send rating. Status Code: ${response.statusCode}");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: ${e.toString()}");
    }
  }
}
