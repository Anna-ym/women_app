import 'dart:async';
import 'dart:convert';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:women_app/sample.dart';

class LocationUpdateApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LocationUpdatePage(),
    );
  }
}

class LocationUpdatePage extends StatefulWidget {
  @override
  _LocationUpdatePageState createState() => _LocationUpdatePageState();
}

class _LocationUpdatePageState extends State<LocationUpdatePage> {
  Timer? _locationTimer;

  @override
  void initState() {
    super.initState();
    _startLocationUpdates();
    requestNotificationPermission();
  }

  /// Starts periodic location updates
  void _startLocationUpdates() {
    _locationTimer = Timer.periodic(Duration(seconds: 10), (timer) async {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      // Save location to SharedPreferences
      await _saveLocationToPrefs(position.latitude, position.longitude);

      // Send location to server
      await _updateLocationToServer(position.latitude, position.longitude);
    });
  }

  /// Saves the location to SharedPreferences
  Future<void> _saveLocationToPrefs(double lat, double lon) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lat', lat.toString());
    await prefs.setString('lon', lon.toString());
    print("Location saved to SharedPreferences: ($lat, $lon)");
  }
  void requestNotificationPermission() {
    print("Started  ******************************8     ");
    AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
      if (!isAllowed) {
        // Request permission
        AwesomeNotifications().requestPermissionToSendNotifications();
      }
    });
  }


  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();
  /// Sends the current location to the server
  Future<void> _updateLocationToServer(double lat, double lon) async {
    final prefs = await SharedPreferences.getInstance();
    String? url = prefs.getString("url");
    String? lid = prefs.getString("lid");

    if (url == null || lid == null) {
      print("URL or lid not set in SharedPreferences");
      return;
    }

    // try {
      var response = await http.post(
        Uri.parse(url + 'updatelocation'),
        body: {
          'lat': lat.toString(),
          'lon': lon.toString(),
          'lid': lid,
        },
      );
      print("okkkkkkkkkkkkkkkkk");

      // _showPopup("Sample noti===============");
      var responseData = json.decode(response.body);
      print(responseData['s']);
      print("responseData==>"+responseData.toString());
      if (responseData['s'] == "True") {
        showNotification('New Notification');
      }
      if (responseData['status'] == "ok") {
        // /showBasicNotification("Sample noti");
        print("Location updated successfully: ($lat, $lon)");
      } else if (responseData['status'] == "noti") {
        // _showPopup("Sample noti");
        showNotification("Location Alert");
        print("----------------");
        // showBasi/cNotification("Sample noti");
        print("Location updated successfully: ($lat, $lon)");
      } else {
        print("Failed to update location: ${responseData['message']}");
      }
    // } catch (e) {
    //   print("Error updating location: $e");
    // }
  }
  void _showPopup(String content) {
    showDialog(
      context: context,
      barrierDismissible: false, // Prevent dismissing the dialog by tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Her'),
          content: Text(content),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }
  @override
  void dispose() {
    super.dispose();
    _locationTimer?.cancel();
  }
  void showBasicNotification(String noti) {
    print("Started===noti");
    AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: 1, // Unique ID for the notification
        channelKey: 'basic_channel', // Channel key from initialization
        title: 'Hello, World!', // Notification title
        body: noti, // Notification body
        notificationLayout: NotificationLayout.Default,
      ),
    );
  }
// Initialize the notification system
  Future<void> initializeNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher'); // Use your app icon

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
    );

    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse details) {
        if (details.payload != null) {
          // Show the popup when the notification is tapped
          runApp(MyApp(payload: details.payload));
        }
      },
    );
  }

  Future<void> showNotification(String content) async {
    print("==========="+content);
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'channel_id',
      'channel_name',
      channelDescription: 'channel_description',
      importance: Importance.high,
      priority: Priority.high,
    );
    // const AndroidNotificationDetails androidDetailss = AndroidNotificationDetails(
    //   'channelId',
    //   'channelName',
    //   channelDescription: 'channelDescription',
    //   importance: Importance.max,
    //   priority: Priority.high,
    // );
    const NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
    );
print("platformDetails");
print(platformDetails.toString());
print(content.toString());
print("content");
try {
  print(flutterLocalNotificationsPlugin);
  await flutterLocalNotificationsPlugin.show(
    109, // Notification ID
    'HER', // Notification Title
    content, // Notification Body
    platformDetails,
    payload: content, // Pass content as payload
  );
}catch(e)
    {
      print("started=========");
      final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
      await showNotification1(flutterLocalNotificationsPlugin);
    }


  }


  Future<void> notiload()
  async {

    WidgetsFlutterBinding.ensureInitialized();

    // Initialize the notification plugin
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

    // Request notification permission for Android 14+
    await _requestNotificationPermission(flutterLocalNotificationsPlugin);

    // Initialize settings for Android notifications
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    final InitializationSettings initializationSettings =
    InitializationSettings(android: initializationSettingsAndroid);

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }
// Request notification permission (Android 14+)
  Future<void> _requestNotificationPermission(
      FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin) async {
    // final bool? permissionGranted =await flutterLocalNotificationsPlugin.requestPermission();
    //
    // if (permissionGranted != null && permissionGranted) {
    //   print("Notification permission granted");
    // } else {
    //   print("Notification permission denied");
    // }
  }

// Show a test notification
  Future<void> showNotification1(
      FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin) async {
    var androidDetails = AndroidNotificationDetails(
      'your_channel_id',
      'your_channel_name',
      importance: Importance.high,
      priority: Priority.high,
    );

    var platformDetails = NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.show(
      0,
      'New Notification',
      'You are in danger zone!',
      platformDetails,
    );
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Location Update'),
      ),
      body: Center(
        child: Text(
          'Updating location every 10 seconds...',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}

void main() {
  runApp(LocationUpdateApp());
}
