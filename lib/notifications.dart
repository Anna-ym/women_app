import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';
import 'mainpage.dart';

class Notifications extends StatefulWidget {
  @override
  _NotificationsState createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  List<String> ccid_ = <String>[];
  List<String> name_ = <String>[];
  List<String> date_ = <String>[];
  List<String> latitude_ = <String>[];
  List<String> longitude_ = <String>[];

  _NotificationsState() {
    load();
  }

  Future<void> load() async {
    List<String> ccid = <String>[];
    List<String> name = <String>[];
    List<String> date = <String>[];
    List<String> latitude = <String>[];
    List<String> longitude = <String>[];

    try {
      final pref = await SharedPreferences.getInstance();
      String lid = pref.getString("lid").toString();
      String ip = pref.getString("url").toString();

      String url = ip + "view_emgmsg";
      var data = await http.post(Uri.parse(url), body: {
        "lid": lid,
      });

      var jsondata = json.decode(data.body);
      String status = jsondata['status'];
      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        ccid.add(arr[i]['id'].toString());
        name.add(arr[i]['name'].toString());
        date.add(arr[i]['date'].toString());
        latitude.add(arr[i]['latitude'].toString());
        longitude.add(arr[i]['longitude'].toString());
      }
      setState(() {
        ccid_ = ccid;
        name_ = name;
        date_ = date;
        latitude_ = latitude;
        longitude_ = longitude;
      });
    } catch (e) {
      print("Error ------------------- " + e.toString());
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
          title: Text("Notifications"),
          backgroundColor: Colors.purple,
        ),
        body: WillPopScope(
          child: Container(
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
                return ListTile(
                  onTap: () {},
                  title: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Column(
                      children: [
                        Card(
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Name on the left
                                    Text(
                                      name_[index],
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    // Date on the right
                                    Text(
                                      date_[index],
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "Latitude: ${latitude_[index]}",
                                  style: TextStyle(fontSize: 16),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "Longitude: ${longitude_[index]}",
                                  style: TextStyle(fontSize: 16),
                                ),
                                SizedBox(height: 16),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      final double lat = double.tryParse(latitude_[index]) ?? 0.0;
                                      final double lng = double.tryParse(longitude_[index]) ?? 0.0;

                                      final Uri googleMapsUri = Uri.parse("https://www.google.com/maps/search/?api=1&query=$lat,$lng");

                                      if (lat == 0.0 || lng == 0.0) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text("Invalid location data")),
                                        );
                                        return;
                                      }

                                      if (await canLaunchUrl(googleMapsUri)) {
                                        await launchUrl(googleMapsUri, mode: LaunchMode.externalApplication);
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text("Could not launch Google Maps")),
                                        );
                                      }
                                    },
                                    child: Text("Track"),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          elevation: 5,
                          margin: EdgeInsets.all(10),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          onWillPop: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => HomeScreen()));
            return Future.value(false); // Prevents default back navigation
          },
        ),
      ),
    );
  }
}
