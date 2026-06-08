import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class unsafeareaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Search Area',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: unsafearea(),
    );
  }
}

class unsafearea extends StatefulWidget {
  @override
  _unsafeareaState createState() => _unsafeareaState();
}

class _unsafeareaState extends State<unsafearea> {
  final TextEditingController _areanameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  LatLng? _selectedLocation;
  late GoogleMapController _mapController;

  /// Handles taps on the map and updates the selected location
  void _onMapTapped(LatLng location) {
    setState(() {
      _selectedLocation = location;
    });
    _animateCamera(location);
  }

  /// Searches for a place and updates the map to focus on it
  Future<void> _searchPlace(String query) async {
    if (query.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a place to search.')),
      );
      return;
    }

    final url = 'https://nominatim.openstreetmap.org/search?format=json&q=$query';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        if (data.isNotEmpty) {
          final place = data[0];
          final lat = double.parse(place['lat']);
          final lon = double.parse(place['lon']);
          LatLng newLocation = LatLng(lat, lon);
          setState(() {
            _selectedLocation = newLocation;
            _areanameController.text = place['display_name'] ?? 'Unknown';
          });
          _animateCamera(newLocation);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Location found and marked on the map.')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Place not found.')),
          );
        }
      } else {
        throw Exception('Failed to fetch place');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching place: $e')),
      );
    }
  }

  /// Animates the camera to a new location
  void _animateCamera(LatLng target) {
    _mapController.animateCamera(CameraUpdate.newLatLng(target));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search Area'),
      ),
      body: Column(
        children: [
          Expanded(
            child: GoogleMap(
              onMapCreated: (GoogleMapController controller) {
                _mapController = controller;
              },
              onTap: _onMapTapped,
              initialCameraPosition: CameraPosition(
                target: LatLng(11.344895078472197, 75.92013925825333),
                zoom: 14,
              ),
              markers: _selectedLocation != null
                  ? {
                Marker(
                  markerId: MarkerId('selected-location'),
                  position: _selectedLocation!,
                ),
              }
                  : {},
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _areanameController,
                  decoration: InputDecoration(labelText: 'Area Name'),
                ),
                TextField(
                  controller: _descriptionController,
                  decoration: InputDecoration(labelText: 'Description'),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _searchController,
                  onSubmitted: _searchPlace,
                  decoration: InputDecoration(
                    labelText: 'Search Place',
                    suffixIcon: IconButton(
                      icon: Icon(Icons.search),
                      onPressed: () {
                        _searchPlace(_searchController.text);
                      },
                    ),
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    if (_selectedLocation != null) {
                      final latitude = _selectedLocation!.latitude;
                      final longitude = _selectedLocation!.longitude;
                      final areaname = _areanameController.text;
                      final description = _descriptionController.text;

                      if (areaname.isEmpty || description.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Please fill in all fields.')),
                        );
                        return;
                      }

                      // Handle saving the area details (e.g., send to backend)
                      print('Latitude: $latitude');
                      print('Longitude: $longitude');
                      print('Area Name: $areaname');
                      print('Description: $description');

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Area details saved successfully!')),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Please select a location on the map.')),
                      );
                    }
                  },
                  child: Text('Save'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _areanameController.dispose();
    _descriptionController.dispose();
    _searchController.dispose();
    super.dispose();
  }
}