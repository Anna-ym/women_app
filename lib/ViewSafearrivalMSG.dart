import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:women_app/mainpage.dart';


class Viewsafearrival extends StatefulWidget {
  @override
  _ViewsafearrivalState createState() => _ViewsafearrivalState();
}

class _ViewsafearrivalState extends State<Viewsafearrival> {
  List<String> name_ = [];
  List<String> notification_ = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    List<String> name = <String>[];
    List<String> notification = <String>[];
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url") ?? '';
      String id=pref.getString('lid').toString();
      if (ip.isEmpty) {
        print("URL is empty. Please set the URL.");
        return;
      }
      String url = ip + "viewsafearrival";

      print("Fetching data from: $url");

      var response = await http.post(Uri.parse(url), body: {
        'lid':id
      });
      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        String status = jsonData['status'];

        if (status == "ok") {
          var arr = jsonData["data"];

          for (int i = 0; i < arr.length; i++) {
            name.add(arr[i]['name'].toString());
            notification.add(arr[i]['notiftext'].toString());
          }
          setState(() {
          name_=name;
          notification_=notification;

          });
        } else {
          print("Error: $status");
        }
      } else {
        print("Failed to fetch data, status code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error during data fetch: $e");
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
          title: Text("View Safe Arrival Texts"),
          backgroundColor: Colors.purple,
        ),
        body: ListView.builder(
          physics: BouncingScrollPhysics(),
          itemCount: name_.length,
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              onTap: () {
                // // Navigator.push(
                // //   context,
                //   // MaterialPageRoute(
                //   //   builder: (context) => DetailView(
                //   //     name: name_[index],
                //   //     notification: notification_[index],
                //   //   ),
                //   // ),
                // );
              },
              child: Card(
                margin: EdgeInsets.all(8.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name_[index],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        notification_[index],
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}


