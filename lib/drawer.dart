import 'package:flutter/material.dart';
import 'package:women_app/safearrivalnotification.dart';
import 'package:women_app/feedback.dart';
import 'package:women_app/send_feedback.dart';
import 'safetytips.dart';
import 'viewdangerspot.dart';
import 'mainpage.dart';
import 'login.dart';
import 'ViewSafearrivalMSG.dart';

class Drawerclass extends StatelessWidget {
  const Drawerclass({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/background_image.jpg'), // Path to your image
                fit: BoxFit.cover, // Adjusts the image to cover the entire area
              ),
            ),
            child: Center(
              child: Text(
                "HER",
                style: TextStyle(
                  color: Colors.purpleAccent,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0, // Adds space between letters
                ),
              ),
            ),
          ),
          _buildDrawerTile(
            context,
            icon: Icons.home,
            title: "Home",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            ),
          ),
          _buildDrawerTile(
            context,
            icon: Icons.tips_and_updates,
            title: "Safety Tips",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Safetytips()),
            ),
          ),
          _buildDrawerTile(
            context,
            icon: Icons.share_arrival_time,
            title: "Safe Arrival",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => safearrival()),
            ),
          ),
          _buildDrawerTile(
            context,
            icon: Icons.location_city,
            title: "Danger Spots",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ViewDangerSpot()),
            ),
          ),
          _buildDrawerTile(
            context,
            icon: Icons.mark_email_unread_sharp,
            title: "View Safe Arrival Texts",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Viewsafearrival()),
            ),
          ),
          _buildDrawerTile(
            context,
            icon: Icons.feedback,
            title: "Feedback",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ViewFeedbacks()),
            ),
          ),
          _buildDrawerTile(
            context,
            icon: Icons.feedback,
            title: "Send Feedback",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RatingPage(workerId: 'll'),
              ),
            ),
          ),
          _buildDrawerTile(
            context,
            icon: Icons.logout,
            title: "Logout",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Login()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerTile(BuildContext context, {required IconData icon, required String title, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(
        icon,
        color: Colors.purpleAccent, // Change icon color
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500, // Lighter text weight
          color: Colors.purple.shade700, // Adjust text color
        ),
      ),
      onTap: onTap,
    );
  }
}
