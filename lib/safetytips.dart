import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:women_app/mainpage.dart';

class Safetytips extends StatefulWidget {
  @override
  _SafetytipsState createState() => _SafetytipsState();
}

class _SafetytipsState extends State<Safetytips> {
  List<String> ccid_ = [];
  List<String> description_ = [];
  List<String> image_ = [];
  // List<String> relation_ = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url") ?? '';
      String url = ip + "user_safetytips";

      print("Fetching data from: $url");

      var response = await http.post(Uri.parse(url), body: {});
      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        String status = jsonData['status'];

        if (status == "ok") {
          List<dynamic> arr = jsonData["data"];
          setState(() {
            ccid_ = arr.map((item) => item['id'].toString()).toList();
            description_ = arr.map((item) => item['description'].toString()).toList();
            // number_ = arr.map((item) => item['phnumber'].toString()).toList();
            image_ = arr.map((item) => item['image'].toString()).toList();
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
          title: Text("Safety Tips"),
          backgroundColor: Colors.purple,
        ),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/rating1.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: ListView.builder(
            physics: BouncingScrollPhysics(),
            itemCount: ccid_.length,
            itemBuilder: (BuildContext context, int index) {
              return GestureDetector(
                onTap: () {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => DetailView(
                  //       description: description_[index],
                  //       // number: number_[index],
                  //       image: image_[index],
                  //     ),
                  //   ),
                  // );
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    elevation: 8,
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      children: [
                        // Background image for the card
                        image_[index].isNotEmpty
                            ? Image.network(
                          image_[index],
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[300],
                              height: 200,
                              child: Icon(Icons.image_not_supported, size: 100),
                            );
                          },
                        )
                            : Container(
                          color: Colors.grey[300],
                          height: 200,
                          child: Icon(Icons.image_not_supported, size: 100),
                        ),
                        // Overlay gradient for better text readability
                        Container(
                          width: double.infinity,
                          height: 200,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.black54, Colors.transparent],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                        ),
                        // Card content
                        Positioned(
                          bottom: 10,
                          left: 10,
                          right: 10,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                description_[index],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              // SizedBox(height: 5),
                              // Text(
                              //   number_[index],
                              //   style: TextStyle(
                              //     color: Colors.white70,
                              //     fontSize: 14,
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// class DetailView extends StatelessWidget {
//   final String description;
//   // final String number;
//   final String image;
//
//   DetailView({required this.description, required this.image});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Safety Tips"),
//       ),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               image.isNotEmpty
//                   ? Image.network(
//                 image,
//                 width: 200,
//                 height: 200,
//                 fit: BoxFit.cover,
//                 errorBuilder: (context, error, stackTrace) {
//                   return Icon(Icons.image_not_supported, size: 200);
//                 },
//               )
//                   : Icon(Icons.image_not_supported, size: 200),
//               SizedBox(height: 16),
//               Text(
//                 "Description: $description",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               // SizedBox(height: 8),
//               // Text(
//               //   "Number: $number",
//               //   style: TextStyle(fontSize: 16),
//               // ),
//               SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: () {
//                   Navigator.pop(context);
//                 },
//                 child: Text("Back"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
