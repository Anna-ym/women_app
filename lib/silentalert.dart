import 'dart:ffi';

import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:women_app/mainpage.dart'; // Adjust the import according to your file structure

// Create a new page to show the success message after the countdown
class AlertSentPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Alert Sent"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Your alert has been sent!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Go back to the previous page
              },
              child: Text("Back"),
            ),
          ],
        ),
      ),
    );
  }
}

class CountdownPage extends StatefulWidget {
  @override
  _CountdownPageState createState() => _CountdownPageState();
}

class _CountdownPageState extends State<CountdownPage> {
  int _counter = 3; // Countdown starts at 3
  late Timer _timer; // Timer for countdown
  bool _isCancelled = false; // To track if the countdown is cancelled

  @override
  void initState() {
    super.initState();
    _startCountdown(); // Start countdown on page load
  }

  // Start the countdown timer
  void _startCountdown() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_counter > 1 && !_isCancelled) {
        setState(() {
          _counter--;
        });
      } else {
        _timer.cancel(); // Stop the countdown when it reaches 1 or is cancelled
        // Trigger alert when the countdown finishes
        if (!_isCancelled) {
          _sendAlertToServer();
        }
      }
    });
  }

  // Send alert to the server
  Future<void> _sendAlertToServer() async {
    final prefs = await SharedPreferences.getInstance();
    String? url = prefs.getString("url");
    String? lid = prefs.getString("lid");
    String? lati = prefs.getString('lat');
    String? longi = prefs.getString('lon');
    String? sessionToken = prefs.getString("lid");

    if (url == null || sessionToken == null) {
      print("URL or session token not set in SharedPreferences");
      return;
    }

    try {
      // Send alert to the server
      var response = await http.post(
        Uri.parse(url+'emg'),
        body: {
          'lid': lid,
          'lati': lati,
          'longi': longi,

        },
      );

      var responseData = json.decode(response.body);
      if (responseData['status'] == "ok") {
        print("Alert sent successfully.");
        // Navigate to the Alert Sent page
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => AlertSentPage()),
        );
      } else {
        print("Failed to send alert: ${responseData['message']}");
      }
    } catch (e) {
      print("Error sending alert: $e");
    }
  }

  // Cancel the countdown
  void _cancelCountdown() {
    setState(() {
      _isCancelled = true;
    });
    _timer.cancel(); // Stop the timer immediately
    // Navigate to another page after canceling
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen()), // Navigating to the home page
    );
  }

  @override
  void dispose() {
    _timer.cancel(); // Cancel the timer if the page is disposed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Silent Alert"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Text alert above the countdown
              Text(
                "Alert: Sending in...",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.red),
              ),
              SizedBox(height: 40),
              // Display the countdown timer
              Text(
                '$_counter',
                style: TextStyle(
                    fontSize: 100,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue),
              ),
              SizedBox(height: 40),
              // Cancel button
              ElevatedButton(
                onPressed: _cancelCountdown,
                child: Text(
                  'Cancel',
                  style: TextStyle(fontSize: 18),
                ),
                style: ElevatedButton.styleFrom(primary: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: CountdownPage(),
  ));
}
