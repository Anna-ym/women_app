import 'package:flutter/material.dart';
import 'package:women_app/trustedcontact.dart'; // Ensure you have the right import
import 'drawer.dart';
import 'helpline.dart';
import 'notifications.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:audioplayers/audioplayers.dart';
import 'silentalert.dart';

class HomeScreen extends StatelessWidget {
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text("HER: Your Safety Companion"),
          backgroundColor: Colors.purple, // Change AppBar color to purple
        ),
        drawer: const Drawerclass(),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/img.jpg"), // Make sure the image path is correct
              fit: BoxFit.cover, // Cover the whole screen
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Centering Panic Alert and Silent Alert with larger size
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildFeatureCard(context, "PANIC ALERT", Icons.notifications_on, isPanic: true, large: true),
                  SizedBox(width: 16), // Spacing between buttons
                  _buildFeatureCard(context, "SILENT ALERT", Icons.contact_emergency, isSilent: true, large: true),
                ],
              ),
              // Horizontal alignment of other sections with a new style
              Column(
                children: [
                  _buildStyledHorizontalCard(context, "Location", Icons.location_on, isLocation: true),
                  _buildStyledHorizontalCard(context, "Trusted Contacts", Icons.contacts, isTrustedContacts: true),
                  _buildStyledHorizontalCard(context, "Notifications", Icons.notifications, isNotifications: true),
                  _buildStyledHorizontalCard(context, "Helpline Numbers", Icons.phone, ishelpline: true),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
      BuildContext context,
      String title,
      IconData icon, {
        bool isTrustedContacts = false,
        bool ishelpline = false,
        bool isNotifications = false,
        bool isLocation = false,
        bool isPanic = false,
        bool isSilent = false,
        bool large = false, // New parameter to control size
      }) {
    double cardSize = large ? 150.0 : 100.0; // Increase size for Panic and Silent Alert

    return Card(
      elevation: 4,
      child: InkWell(
        onTap: () {
          if (isTrustedContacts) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => trustedcontact()),
            );
          } else if (ishelpline) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Helpline()),
            );
          } else if (isNotifications) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Notifications()),
            );
          } else if (isPanic) {
            _audioPlayer.play(AssetSource('siren-alert-96052.mp3'));
          } else if (isLocation) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => GoogleMapsLauncher(latitude: 11.71303, longitude: 75.56373),
              ),
            );
          } else if (isSilent) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CountdownPage()),
            );
          } else {
            print("Tapped on $title");
          }
        },
        child: Container(
          width: cardSize, // Adjust the size dynamically
          height: cardSize,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 50,
              ),
              SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // New style for horizontal cards (Location, Trusted Contacts, Notifications, Helpline)
  Widget _buildStyledHorizontalCard(
      BuildContext context,
      String title,
      IconData icon, {
        bool isTrustedContacts = false,
        bool ishelpline = false,
        bool isNotifications = false,
        bool isLocation = false,
      }) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
      color: Colors.purple[100], // Purple background color for emphasis
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // Rounded corners
      ),
      child: ListTile(
        leading: Icon(
          icon,
          size: 40,
          color: Colors.purple, // Change icon color
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold, // Bold text for emphasis
            color: Colors.purple, // Change text color to purple
          ),
        ),
        onTap: () {
          if (isTrustedContacts) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => trustedcontact()),
            );
          } else if (ishelpline) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Helpline()),
            );
          } else if (isNotifications) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Notifications()),
            );
          } else if (isLocation) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => GoogleMapsLauncher(latitude: 11.71303, longitude: 75.56373),
              ),
            );
          } else {
            print("Tapped on $title");
          }
        },
      ),
    );
  }
}

class GoogleMapsLauncher extends StatelessWidget {
  final double latitude;
  final double longitude;

  GoogleMapsLauncher({required this.latitude, required this.longitude});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final Uri googleMapsUri = Uri.parse("https://www.google.com/maps/search/?api=1&query=$latitude,$longitude");

      if (await canLaunchUrl(googleMapsUri)) {
        await launchUrl(googleMapsUri, mode: LaunchMode.externalApplication);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Could not open Google Maps")),
        );
      }

      // Navigate back after launching Google Maps
      Navigator.pop(context);
    });

    return Scaffold(
      body: Center(
        child: CircularProgressIndicator(), // Optional loading indicator
      ),
    );
  }
}
