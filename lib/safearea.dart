import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'mainpage.dart';


class safearea extends StatefulWidget {
  @override
  _safeareaState createState() => _safeareaState();
}

class _safeareaState extends State<safearea> {
  // Lists to store safearea and their replies
  // List<String> safearea = [];
  // List<String> replies = [];

  List<String> ccid_ = <String>[];
  List<String> areaname_ = <String>[];
  List<String> description_ = <String>[];
  // List<String> details_ = <String>[];
  // List<String> type_ = <String>[];

  _safeareaState() {
    load();
  }

  Future<void> load() async {
    List<String> ccid = <String>[];
    List<String> areaname = <String>[];
    List<String> description = <String>[];
    // List<String> type = <String>[];
    // List<String> details = <String>[];

    try {
      final pref = await SharedPreferences.getInstance();
      String lid = pref.getString("lid").toString();
      String ip = pref.getString("url").toString();
      // String lid= pref.getString("lid").toString();

      String url = ip + "view_safearea";
      print(url);
      var data = await http.post(Uri.parse(url), body: {
        "lid":lid
      });

      var jsondata = json.decode(data.body);
      String status = jsondata['status'];

      var arr = jsondata["data"];

      print(arr);

      print(arr.length);

      // List<String> schid_ = <String>[];
      // List<String> date_ = <String>[];
      // List<String> type_ = <String>[];

      for (int i = 0; i < arr.length; i++) {
        ccid.add(arr[i]['id'].toString());
        areaname.add(arr[i]['areaname'].toString());
        description.add(arr[i]['description'].toString());
        // safearea.add(arr[i]['contactname'].toString());
        // details.add(arr[i]['contactname'].toString());
      }
      setState(() {
        ccid_ = ccid;
        areaname_ = areaname;
        description_ = description;
        // details_ = details;
        // type_ = type;
      });
      print(status);
    } catch (e) {
      print("Error ------------------- " + e.toString());
      //there is an error during converting file image to base64 encoding.
    }
    // ... Your existing code for loading safeareas ...
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("SAFE AREA"),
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
                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 250,
                        child: Card(
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          // Inside your ListView.builder
                          child: Column(
                            children: [
                              SizedBox(
                                height: 16,
                              ),
                              Row(
                                children: [
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Flexible(
                                    flex: 2,
                                    fit: FlexFit.loose,
                                    child: Row(
                                      children: [Text(" Area Name")],
                                    ),
                                  ),
                                  Flexible(
                                    flex: 3,
                                    fit: FlexFit.loose,
                                    child: Row(
                                      children: [Text(areaname_[index])],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 16,
                              ),
                              Row(
                                children: [
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Flexible(
                                    flex: 2,
                                    fit: FlexFit.loose,
                                    child: Row(
                                      children: [Text("Description")],
                                    ),
                                  ),

                                  Flexible(
                                    flex: 3,
                                    fit: FlexFit.loose,
                                    child: Row(
                                      children: [Text(description_[index])],
                                    ),
                                  ),
                                ],
                              ),
                              // SizedBox(
                              //   height: 16,
                              // ),
                              // Row(
                              //   children: [
                              //     SizedBox(
                              //       width: 10,
                              //     ),
                              //     Flexible(
                              //       flex: 2,
                              //       fit: FlexFit.loose,
                              //       child: Row(
                              //         children: [Text("Relation")],
                              //       ),
                              //     ),
                              //
                              //     Flexible(
                              //       flex: 3,
                              //       fit: FlexFit.loose,
                              //       child: Row(
                              //         children: [Text(relation_[index])],
                              //       ),
                              //     ),
                              //   ],
                              // ),
                              // SizedBox(
                              //   height: 16,
                              // ),
                              // Row(
                              //   children: [
                              //     SizedBox(
                              //       width: 10,
                              //     ),
                              //     Flexible(
                              //       flex: 2,
                              //       fit: FlexFit.loose,
                              //       child: Row(
                              //         children: [Text("MENU")],
                              //       ),
                              //     ),
                              //     Flexible(
                              //       flex: 3,
                              //       fit: FlexFit.loose,
                              //       child: Row(
                              //         children: [Text(reply_[index])],
                              //       ),
                              //     ),
                              //   ],
                              // ),
                              // SizedBox(
                              //   height: 16,
                              // ),
                              // Row(
                              //   children: [
                              //     SizedBox(
                              //       width: 10,
                              //     ),
                              //     Flexible(
                              //       flex: 2,
                              //       fit: FlexFit.loose,
                              //       child: Row(
                              //         children: [Text("TYPE")],
                              //       ),
                              //     ),
                              //     Flexible(
                              //       flex: 3,
                              //       fit: FlexFit.loose,
                              //       child: Row(
                              //         children: [Text(type_[index])],
                              //       ),
                              //     ),
                              //   ],
                              // ),
                              SizedBox(
                                height: 16,
                              ),
                              // Add your ElevatedButton here
                              ElevatedButton (
                                onPressed: () async {
                                  String id = ccid_[index];
                                  final sh =
                                  await SharedPreferences.getInstance();
                                  String url =
                                  sh.getString("url").toString();

                                  var data = await http.post(
                                    Uri.parse(url + "del_safearea"),
                                    body: {'id': id},
                                  );

                                  var jasondata = json.decode(data.body);
                                  String status =
                                  jasondata['status'].toString();

                                  if (status == "ok") {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => safearea()));
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      SnackBar(
                                        content: Text('Deleted'),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  }
                                  else
                                  { ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    SnackBar(
                                      content: Text('Not Deleted'),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );}
                                },
                                child: Text("Delete"), // Text for your button
                                style: ElevatedButton.styleFrom(
                                  primary: Colors.blue, // Background color
                                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  textStyle: TextStyle(fontSize: 16),
                                ),
                              ),

                            ],
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          elevation: 5,
                          margin: EdgeInsets.all(10),
                        ),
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
          return Future.value(
              false); // Returning false prevents the default back navigation
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add, color: Colors.cyan),
            label: 'NEW',
          ),
        ],
        onTap: (index) {
          if (index == 0) {
            // Navigate to the Home() screen when the Home icon is tapped
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => HomeScreen(),
            ));
          } else if (index == 1) {
            // Navigate to the NewsafeareaPage() when the New safearea icon is tapped
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => NewsafeareaPage(),
              ),
            ).then((newsafearea) {
              if (newsafearea != null) {
                setState(() {
                  // safearea.add(newsafearea);
                  // replies.add("Expert Reply for New safearea");
                });
              }
            });
          }
        },
      ),
    );
  }
}

class NewsafeareaPage extends StatefulWidget {
  @override
  _NewsafeareaPageState createState() => _NewsafeareaPageState();
}

class _NewsafeareaPageState extends State<NewsafeareaPage> {
  final TextEditingController _areanameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  // final TextEditingController _relationController = TextEditingController();
  // final TextEditingController _detailsController = TextEditingController();
  // final TextEditingController _itemController = TextEditingController();
  final _formKey = GlobalKey<FormState>(); // Add a global key for the form

  @override
  void dispose() {
    _areanameController.dispose();
    _descriptionController.dispose();
    // _relationController.dispose();
    // _detailsController.dispose();
    // _itemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add New Safearea"),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/rating1.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: WillPopScope(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextFormField(
                      controller: _areanameController,
                      decoration: InputDecoration(
                        hintText: "Enter areaname...",
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter areaname';
                        }
                        return null; // Return null if the input is valid
                      },
                    ),

                    // TextFormField(
                    //   controller: _descriptionController,
                    //   decoration: InputDecoration(
                    //     hintText: "Enter description...",
                    //   ),
                    //   validator: (value) {
                    //     if (value!.isEmpty) {
                    //       return 'Please enter description';
                    //     }
                        // Validate phone number format (e.g., 10 digits)
                    //     String pattern = r'^[0-9]{10}$'; // Regex for 10-digit number
                    //     RegExp regExp = RegExp(pattern);
                    //     if (!regExp.hasMatch(value)) {
                    //       return 'Please enter a valid 10-digit phone number';
                    //     }
                    //     return null; // Return null if the input is valid
                    //   },
                    // ),

                    TextFormField(
                      controller: _descriptionController,
                      decoration: InputDecoration(
                        hintText: "Enter description...",
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter description';
                        }
                        return null; // Return null if the input is valid
                      },
                    ),


                    ElevatedButton(
                      onPressed: () async {
                        if (!_formKey.currentState!.validate()) {
                          print("Not validated");
                        } else {
                          final sh = await SharedPreferences.getInstance();
                          String url = sh.getString("url").toString();
                          String areaname = _areanameController.text.toString();
                          String description = _descriptionController.text.toString();
                          // String relation = _relationController.text.toString();
                          // String details =_detailsController.text.toString();
                          // String item=_itemController.text.toString();

                          String lid = sh.getString("lid").toString();

                          var data = await http.post(
                            Uri.parse(url + "add_safearea"),
                            body: {
                              'areaname': areaname,
                              'description': description,
                              // 'relation': relation,
                              'lid': lid,
                              // 'type': type,
                            },
                          );
                          var jasondata = json.decode(data.body);
                          String status = jasondata['status'].toString();
                          if (status == "ok") {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => safearea()));
                            // ScaffoldMessenger.of(context).showSnackBar(
                            // SnackBar(
                            //   // content: Text('Will be replied soon..'),
                            //   duration: Duration(seconds: 4),
                            // ),
                            // );

                          }
                        }
                      },
                      child: Text("Submit"),
                    ),
                  ],
                ),
              ),
              onWillPop: () async {
                // Handle the back button press or pop gesture here
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => safearea()));
                return true;
              },
            ),
          ),
        ),
      ),
    );
  }
}


// import 'package:flutter/material.dart';
//
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// import 'mainpage.dart';
//
//
//
//
// class safearea extends StatefulWidget {
//   @override
//   _safeareaState createState() => _safeareaState();
// }
//
// class _safeareaState extends State<safearea> {
//   // Lists to store safearea and their replies
//   // List<String> safearea = [];
//   // List<String> name = [];
//
//   List<String> ccid_ = <String>[];
//   List<String> name_ = <String>[];
//   List<String> trustednumber_ = <String>[];
//   List<String> relation_ = <String>[];
//
//
//
//   _safeareaState() {
//     load();
//   }
//
//   Future<void> load() async {
//     List<String> ccid = <String>[];
//     List<String> name = <String>[];
//     List<String> trustednumber = <String>[];
//     List<String> relation = <String>[];
//
//
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String lid = pref.getString("lid").toString();
//       String ip = pref.getString("url").toString();
//       // String lid= pref.getString("lid").toString();
//
//       String url = ip + "view_safeareas";
//       print(url);
//       var data = await http.post(Uri.parse(url), body: {});
//
//       var jsondata = json.decode(data.body);
//       String status = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       print(arr);
//
//       print(arr.length);
//
//       // List<String> schid_ = <String>[];
//       // List<String> date_ = <String>[];
//       // List<String> type_ = <String>[];
//
//       for (int i = 0; i < arr.length; i++) {
//         ccid.add(arr[i]['id'].toString());
//         name.add(arr[i]['Name'].toString());
//        trustednumber.add(arr[i]['Number'].toString());
//         relation.add(arr[i]['Relation'].toString());
//
//       }
//       setState(() {
//         ccid_ = ccid;
//         name_ = name;
//         trustednumber_ = trustednumber;
//         relation_ =relation;
//
//       });
//       print(status);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//       //there is an error during converting file image to base64 encoding.
//     }
//     // ... Your existing code for loading safeareas ...
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("MANAGE CONTACTS"),
//       ),
//       body: WillPopScope(
//         child: Container(
//           decoration: BoxDecoration(
//             image: DecorationImage(
//               image: AssetImage('assets/rating1.png'),
//               fit: BoxFit.cover,
//             ),
//           ),
//           child: ListView.builder(
//             physics: BouncingScrollPhysics(),
//             itemCount: ccid_.length,
//             itemBuilder: (BuildContext context, int index) {
//               return ListTile(
//                 onTap: () {},
//                 title: Padding(
//                   padding: const EdgeInsets.all(4.0),
//                   child: Column(
//                     children: [
//                       Container(
//                         width: MediaQuery.of(context).size.width,
//                         height: 250,
//                         child: Card(
//                           clipBehavior: Clip.antiAliasWithSaveLayer,
//                           // Inside your ListView.builder
//                           child: Column(
//                             children: [
//
//                               SizedBox(
//                                 height: 16,
//                               ),
//                               Row(
//                                 children: [
//                                   SizedBox(
//                                     width: 10,
//                                   ),
//                                   Flexible(
//                                     flex: 2,
//                                     fit: FlexFit.loose,
//                                     child: Row(
//                                       children: [Text("name")],
//                                     ),
//                                   ),
//
//                                   Flexible(
//                                     flex: 3,
//                                     fit: FlexFit.loose,
//                                     child: Row(
//                                       children: [Text(name_[index])],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               SizedBox(
//                                 height: 16,
//                               ),
//                               Row(
//                                 children: [
//                                   SizedBox(
//                                     width: 10,
//                                   ),
//                                   Flexible(
//                                     flex: 2,
//                                     fit: FlexFit.loose,
//                                     child: Row(
//                                       children: [Text("trustednumber")],
//                                     ),
//                                   ),
//
//                                   Flexible(
//                                     flex: 3,
//                                     fit: FlexFit.loose,
//                                     child: Row(
//                                       children: [Text(trustednumber_[index])],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               SizedBox(
//                                 height: 16,
//                               ),
//                               Row(
//                                 children: [
//                                   SizedBox(
//                                     width: 10,
//                                   ),
//                                   Flexible(
//                                     flex: 2,
//                                     fit: FlexFit.loose,
//                                     child: Row(
//                                       children: [Text("Relation")],
//                                     ),
//                                   ),
//                                   Flexible(
//                                     flex: 3,
//                                     fit: FlexFit.loose,
//                                     child: Row(
//                                       children: [Text(relation_[index])],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               // SizedBox(
//                               //   height: 16,
//                               // ),
//                               // Row(
//                               //   children: [
//                               //     SizedBox(
//                               //       width: 10,
//                               //     ),
//                               //     Flexible(
//                               //       flex: 2,
//                               //       fit: FlexFit.loose,
//                               //       child: Row(
//                               //         children: [Text("TYPE")],
//                               //       ),
//                               //     ),
//                               //     Flexible(
//                               //       flex: 3,
//                               //       fit: FlexFit.loose,
//                               //       child: Row(
//                               //         children: [Text(type_[index])],
//                               //       ),
//                               //     ),
//                               //   ],
//                               // ),
//                               // SizedBox(
//                               //   height: 16,
//                               // ),
//                               // Add your ElevatedButton here
//                               ElevatedButton (
//                                 onPressed: () async {
//                                   String id = ccid_[index];
//                                   final sh =
//                                   await SharedPreferences.getInstance();
//                                   String url =
//                                   sh.getString("url").toString();
//
//                                   var data = await http.post(
//                                     Uri.parse(url + "del_safeareas"),
//                                     body: {'rid': id},
//                                   );
//
//                                   var jasondata = json.decode(data.body);
//                                   String status =
//                                   jasondata['status'].toString();
//
//                                   if (status == "ok") {
//                                     Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                             builder: (context) => HomeScreen()));
//                                     ScaffoldMessenger.of(context)
//                                         .showSnackBar(
//                                       SnackBar(
//                                         content: Text('Deleted'),
//                                         duration: Duration(seconds: 2),
//                                       ),
//                                     );
//                                   }
//                                   else
//                                   { ScaffoldMessenger.of(context)
//                                       .showSnackBar(
//                                     SnackBar(
//                                       content: Text('Not Deleted'),
//                                       duration: Duration(seconds: 2),
//                                     ),
//                                   );}
//                                 },
//                                 child: Text("Delete"), // Text for your button
//                                 style: ElevatedButton.styleFrom(
//                                   primary: Colors.blue, // Background color
//                                   padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                                   textStyle: TextStyle(fontSize: 16),
//                                 ),
//                               ),
//
//                             ],
//                           ),
//
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10.0),
//                           ),
//                           elevation: 5,
//                           margin: EdgeInsets.all(10),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//               );
//             },
//           ),
//         ),
//         onWillPop: () {
//           Navigator.push(
//               context, MaterialPageRoute(builder: (context) => HomeScreen()));
//           return Future.value(
//               false); // Returning false prevents the default back navigation
//         },
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: 0,
//         items: [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.add, color: Colors.cyan),
//             label: 'NEW CONTACT',
//           ),
//         ],
//         onTap: (index) {
//           if (index == 0) {
//             // Navigate to the Home() screen when the Home icon is tapped
//             Navigator.of(context).push(MaterialPageRoute(
//               builder: (context) => HomeScreen(),
//             ));
//           } else if (index == 1) {
//             // Navigate to the NewsafeareaPage() when the New safearea icon is tapped
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => NewsafeareaPage(),
//               ),
//             ).then((newsafearea) {
//               if (newsafearea != null) {
//                 setState(() {
//                   safearea.add(newsafearea);
//                   replies.add("Expert Reply for New safearea");
//                 });
//               }
//             });
//           }
//         },
//       ),
//     );
//   }
// }
//
// class NewsafeareaPage extends StatefulWidget {
//   @override
//   _NewsafeareaPageState createState() => _NewsafeareaPageState();
// }
//
// class _NewsafeareaPageState extends State<NewsafeareaPage> {
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _trustednumberController = TextEditingController();
//   final TextEditingController _relationController = TextEditingController();
//   // final TextEditingController _detailsController = TextEditingController();
//   // final TextEditingController _itemController = TextEditingController();
//   final _formKey = GlobalKey<FormState>(); // Add a global key for the form
//
//   @override
//   void dispose() {
//     _nameController.dispose();
//     _trustednumberController.dispose();
//     _relationController.dispose();
//     // _detailsController.dispose();
//     // _itemController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Write a New safearea"),
//       ),
//       body: SafeArea(
//         child: Form(
//           key: _formKey,
//           child: Container(
//             decoration: BoxDecoration(
//               image: DecorationImage(
//                 image: AssetImage('assets/rating1.png'),
//                 fit: BoxFit.cover,
//               ),
//             ),
//             child: WillPopScope(
//               child: Padding(
//                 padding: EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     TextFormField(
//                       controller: _nameController,
//                       decoration: InputDecoration(
//                         hintText: "Enter your name...",
//                       ),
//                       validator: (value) {
//                         if (value!.isEmpty) {
//                           return 'Please enter name';
//                         }
//                         return null; // Return null if the input is valid
//                       },
//                     ),
//                     TextFormField(
//                       controller: _trustednumberController,
//                       decoration: InputDecoration(
//                         hintText: "Enter number...",
//                       ),
//                       validator: (value) {
//                         if (value!.isEmpty) {
//                           return 'Please enter number';
//                         }
//                         return null; // Return null if the input is valid
//                       },
//                     ),
//                     TextFormField(
//                       controller: _relationController,
//                       decoration: InputDecoration(
//                         hintText: "Enter your relation...",
//                         suffixIcon: Icon(Icons.calendar_today),
//                       ),
//                       readOnly: true, // Prevents manual editing
//                       onTap: () async {
//                         DateTime? pickedDate = await showDatePicker(
//                           context: context,
//                           initialDate: DateTime.now(),
//                           firstDate: DateTime(2000), // You can adjust this as needed
//                           lastDate: DateTime(2101), // You can adjust this as needed
//                         );
//
//                       //   if (pickedDate != null) {
//                       //     // Format the date as YYYY-MM-DD
//                       //     String formattedDate = "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
//                       //     setState(() {
//                       //       _relationController.text = formattedDate;
//                       //     });
//                       //   }
//                       // },
//                       // validator: (value) {
//                     //     if (value!.isEmpty) {
//                     //       return 'Please enter your date';
//                     //     }
//                     //     return null; // Return null if the input is valid
//                     //   },
//                     // ),
//
//
//                     // TextFormField(
//                     //   controller: _detailsController,
//                     //   decoration: InputDecoration(
//                     //     hintText: "Enter your details...",
//                     //   ),
//                     //   validator: (value) {
//                     //     if (value!.isEmpty) {
//                     //       return 'Please enter your details';
//                     //     }
//                     //     return null; // Return null if the input is valid
//                     //   },
//                     // ),
//                     // TextFormField(
//                     //   controller: _typeController,
//                     //   decoration: InputDecoration(
//                     //     hintText: "Enter your type...",
//                     //   ),
//                     //   validator: (value) {
//                     //     if (value!.isEmpty) {
//                     //       return 'Please enter your type';
//                     //     }
//                     //     return null; // Return null if the input is valid
//                     //   },
//                     // ),
//                     ElevatedButton(
//                       onPressed: () async {
//                         if (!_formKey.currentState!.validate()) {
//                           print("Not validated");
//                         } else {
//                           final sh = await SharedPreferences.getInstance();
//                           String url = sh.getString("url").toString();
//                           String name = _nameController.text.toString();
//                           String trustednumber = _trustednumberController.text.toString();
//                           String relation = _relationController.text.toString();
//                           // String details =_detailsController.text.toString();
//                           // String item=_itemController.text.toString();
//
//                           // String lid = sh.getString("lid").toString();
//
//                           var data = await http.post(
//                             Uri.parse(url + "add_safeareas"),
//                             body: {
//                               'name': name,
//                               'trustednumber': trustednumber,
//                               'relation': relation,
//                               // 'details': details,
//                               // 'type': type,
//                             },
//                           );
//                           var jasondata = json.decode(data.body);
//                           String status = jasondata['status'].toString();
//                           if (status == "ok") {
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => HomeScreen()));
//                             // ScaffoldMessenger.of(context).showSnackBar(
//                             // SnackBar(
//                             //   // content: Text('Will be replied soon..'),
//                             //   duration: Duration(seconds: 4),
//                             // ),
//                             // );
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => HomeScreen()));
//                           }
//                         }
//                       },
//                       child: Text("Submit"),
//                     ),
//                   ],
//                 ),
//               ),
//               onWillPop: () async {
//                 // Handle the back button press or pop gesture here
//                 Navigator.push(context,
//                     MaterialPageRoute(builder: (context) => safearea()));
//                 return true;
//               },
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
