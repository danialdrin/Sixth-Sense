import 'package:flutter/material.dart';
import 'dart:async';
import 'package:http/http.dart' as http;

// Widget that represents the Home page of the application
class HomePage extends StatefulWidget {
  final Function(int)? onNavigate;
  
  const HomePage({this.onNavigate, super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// State class for HomePage that handles the UI and logic
class _HomePageState extends State<HomePage> {
  // Selected language value for the dropdown
  String? setval = 'English';

  // List of available languages for the dropdown
  final List<String> drop = ['English', 'Tamil', 'Malayalam', 'Telugu'];

  final LayerLink _layerLink = LayerLink();

  // Add these variables for sensor data
  double currentValue = 0.0;
  List<double> historicalValues = [];
  Timer? updateTimer;

  @override
  void initState() {
    super.initState();
    // Simulate real-time updates
    updateTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      fetchGasLevel();
    });
  }

  @override
  void dispose() {
    updateTimer?.cancel();
    super.dispose();
  }

  Future<void> fetchGasLevel() async {
    try {
      final response = await http.get(Uri.parse('http://192.168.140.247/'));
      if (response.statusCode == 200) {
        final level = double.tryParse(response.body.trim()) ?? 0;
        setState(() {
          currentValue = level;
          historicalValues.add(currentValue);
          if (historicalValues.length > 5) { // Keep last 5 readings
            historicalValues.removeAt(0);
          }
        });
      } else {
        throw Exception("Failed to load data");
      }
    } catch (e) {
      setState(() {
        currentValue = 0;
      });
    }
  }

  // Handler for language dropdown changes
  void ondropchange(String? newValue) {
    setval = newValue;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          // Headset icon for support/help
          const Icon(Icons.headset_mic),
          const SizedBox(width: 20),
          Container(
            width: 120,
            decoration: BoxDecoration(
              color: const Color(0xFFE8E8E8),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  spreadRadius: 0,
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: CompositedTransformTarget(
              link: _layerLink,
              child: DropdownButton<String>(
                value: setval,
                hint: Container(
                  alignment: Alignment.center,
                  child: const Text("English"),
                ),
                underline: Container(),
                alignment: AlignmentDirectional.center,
                isDense: true,
                onChanged: ondropchange,
                dropdownColor: const Color(0xFFE8E8E8),
                itemHeight: 48,
                menuMaxHeight: 200,
                isExpanded: true,
                selectedItemBuilder: (BuildContext context) {
                  return drop.map<Widget>((String item) {
                    return Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        item,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                        ),
                      ),
                    );
                  }).toList();
                },
                items: drop.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Container(
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        value,
                        style: const TextStyle(
                          fontSize: 14,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(width: 20),
        ],
        backgroundColor: const Color(0xFFD9D9D9),
      ),
      // Main content area with device information card
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          height: 280,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 217, 217, 217),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              const SizedBox(height: 5),
              // Device name and control icons
              const Padding(
                padding: EdgeInsets.fromLTRB(30, 5, 30, 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Device Name",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.cloud_upload),
                        SizedBox(width: 15),
                        Icon(Icons.menu),
                      ],
                    ),
                  ],
                ),
              ),
              // Updated data display container
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 0, 30, 5),
                child: GestureDetector(
                  onTap: () {
                    widget.onNavigate?.call(1); // Navigate to Devices page
                  },
                  child: Container(
                    height: 180,
                    decoration: BoxDecoration(
                      border: Border.all(width: 2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Current reading
                        Text(
                          'Current Reading',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              currentValue.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              ' ppm',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        // Historical readings
                        Text(
                          'Recent Readings',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: historicalValues.map((value) {
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              child: Text(
                                value.toStringAsFixed(1),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Action buttons row
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // Share action
                    Column(
                      children: [
                        Icon(Icons.share),
                        Text("Share"),
                      ],
                    ),
                    // Message action
                    Column(
                      children: [
                        Icon(Icons.message),
                        Text("Message"),
                      ],
                    ),
                    // Notification action
                    Column(
                      children: [
                        Icon(Icons.notifications),
                        Text("Notify"),
                      ],
                    ),
                    // Settings action
                    Column(
                      children: [
                        Icon(Icons.settings),
                        Text("Settings"),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}