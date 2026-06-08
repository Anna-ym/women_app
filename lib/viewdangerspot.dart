import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:women_app/mainpage.dart';


class ViewDangerSpot extends StatefulWidget {
  @override
  _ViewDangerSpotState createState() => _ViewDangerSpotState();
}

class _ViewDangerSpotState extends State<ViewDangerSpot> {
  List<String> areaname_ = [];
  List<String> reason_ = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url") ?? '';
      if (ip.isEmpty) {
        print("URL is empty. Please set the URL.");
        return;
      }
      String url = ip + "viewdangerspot";

      print("Fetching data from: $url");

      var response = await http.post(Uri.parse(url), body: {});
      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        String status = jsonData['status'];

        if (status == "ok") {
          List<dynamic> arr = jsonData["data"];
          setState(() {
            areaname_ = arr.map((item) => item['areaname'].toString()).toList();
            reason_ = arr.map((item) => item['reason'].toString()).toList();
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
          title: Text("View Danger Spot"),
          backgroundColor: Colors.purple,
        ),
        body: ListView.builder(
          physics: BouncingScrollPhysics(),
          itemCount: areaname_.length,
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              // onTap: () {
              //   Navigator.push(
              //     context,
              //     MaterialPageRoute(
              //       builder: (context) => DetailView(
              //         areaname: areaname_[index],
              //         reason: reason_[index],
              //       ),
              //     ),
              //   );
              // },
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
                        areaname_[index],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        reason_[index],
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

// class DetailView extends StatelessWidget {
//   final String areaname;
//   final String reason;
//
//   DetailView({required this.areaname, required this.reason});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Danger Spot Details"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               "Area Name: $areaname",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 8),
//             Text(
//               "Reason: $reason",
//               style: TextStyle(fontSize: 16),
//             ),
//             SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: Text("Back"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
