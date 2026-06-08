import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'mainpage.dart';

class trustedcontact extends StatefulWidget {
  @override
  _trustedcontactState createState() => _trustedcontactState();
}

class _trustedcontactState extends State<trustedcontact> {
  List<String> ccid_ = <String>[];
  List<String> name_ = <String>[];
  List<String> number_ = <String>[];
  List<String> relation_ = <String>[];

  _trustedcontactState() {
    load();
  }

  Future<void> load() async {
    List<String> ccid = <String>[];
    List<String> name = <String>[];
    List<String> number = <String>[];
    List<String> relation = <String>[];

    try {
      final pref = await SharedPreferences.getInstance();
      String lid = pref.getString("lid").toString();
      String ip = pref.getString("url").toString();
      String url = ip + "view_trustedcontacts";

      var data = await http.post(Uri.parse(url), body: {
        "lid": lid
      });

      var jsondata = json.decode(data.body);
      String status = jsondata['status'];

      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        ccid.add(arr[i]['id'].toString());
        name.add(arr[i]['contactname'].toString());
        number.add(arr[i]['contactno'].toString());
        relation.add(arr[i]['relation'].toString());
      }
      setState(() {
        ccid_ = ccid;
        name_ = name;
        number_ = number;
        relation_ = relation;
      });
      print(status);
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
          title: Text("TRUSTED CONTACTS"),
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
                        Container(
                          width: MediaQuery.of(context).size.width,
                          height: 250,
                          child: Card(
                            clipBehavior: Clip.antiAliasWithSaveLayer,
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
                                        children: [Text(" Name")],
                                      ),
                                    ),
                                    Flexible(
                                      flex: 3,
                                      fit: FlexFit.loose,
                                      child: Row(
                                        children: [Text(name_[index])],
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
                                        children: [Text("Number")],
                                      ),
                                    ),
                                    Flexible(
                                      flex: 3,
                                      fit: FlexFit.loose,
                                      child: Row(
                                        children: [Text(number_[index])],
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
                                        children: [Text("Relation")],
                                      ),
                                    ),
                                    Flexible(
                                      flex: 3,
                                      fit: FlexFit.loose,
                                      child: Row(
                                        children: [Text(relation_[index])],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 16,
                                ),
                                ElevatedButton(
                                  onPressed: () async {
                                    String id = ccid_[index];
                                    final sh = await SharedPreferences.getInstance();
                                    String url = sh.getString("url").toString();

                                    var data = await http.post(
                                      Uri.parse(url + "del_trustedcontacts"),
                                      body: {'id': id},
                                    );

                                    var jasondata = json.decode(data.body);
                                    String status = jasondata['status'].toString();

                                    if (status == "ok") {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) => trustedcontact()));
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('Deleted'),
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('Not Deleted'),
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                    }
                                  },
                                  child: Text("Delete"),
                                  style: ElevatedButton.styleFrom(
                                    primary: Colors.purpleAccent,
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
            return Future.value(false); // Prevents the default back navigation
          },
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home,color: Colors.purple),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add, color: Colors.purple),
              label: 'NEW CONTACT',
            ),
          ],
          onTap: (index) {
            if (index == 0) {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => HomeScreen(),
              ));
            } else if (index == 1) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NewtrustedcontactPage(),
                ),
              ).then((newtrustedcontact) {
                if (newtrustedcontact != null) {
                  setState(() {});
                }
              });
            }
          },
        ),
      ),
    );
  }
}

class NewtrustedcontactPage extends StatefulWidget {
  @override
  _NewtrustedcontactPageState createState() => _NewtrustedcontactPageState();
}

class _NewtrustedcontactPageState extends State<NewtrustedcontactPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _relationController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    _relationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add New Contact"),
        backgroundColor: Colors.purple,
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
                      controller: _nameController,
                      decoration: InputDecoration(
                        hintText: "Enter name...",
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter name';
                        }
                        return null;
                      },
                    ),
                    TextFormField(
                      controller: _numberController,
                      decoration: InputDecoration(
                        hintText: "Enter number...",
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter number';
                        }
                        String pattern = r'^[0-9]{10}$';
                        RegExp regExp = RegExp(pattern);
                        if (!regExp.hasMatch(value)) {
                          return 'Please enter a valid 10-digit phone number';
                        }
                        return null;
                      },
                    ),
                    TextFormField(
                      controller: _relationController,
                      decoration: InputDecoration(
                        hintText: "Enter relation...",
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter relation';
                        }
                        return null;
                      },
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        if (!_formKey.currentState!.validate()) {
                          print("Not validated");
                        } else {
                          final sh = await SharedPreferences.getInstance();
                          String url = sh.getString("url").toString();
                          String name = _nameController.text.toString();
                          String number = _numberController.text.toString();
                          String relation = _relationController.text.toString();
                          String lid = sh.getString("lid").toString();

                          var data = await http.post(
                            Uri.parse(url + "add_trustedcontacts"),
                            body: {
                              'name': name,
                              'number': number,
                              'relation': relation,
                              'lid': lid,
                            },
                          );
                          var jasondata = json.decode(data.body);
                          String status = jasondata['status'].toString();
                          if (status == "ok") {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => trustedcontact()));
                          }
                        }
                      },
                      child: Text("Submit"),
                    ),
                  ],
                ),
              ),
              onWillPop: () async {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => trustedcontact()));
                return Future.value(false); // Prevents the default back navigation
              },
            ),
          ),
        ),
      ),
    );
  }
}





