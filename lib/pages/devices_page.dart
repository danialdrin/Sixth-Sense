import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import 'package:http/http.dart' as http;
import 'dart:async';

void main() {
  runApp(const GasSensorApp());
}

class GasSensorApp extends StatelessWidget {
  const GasSensorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gas Sensor Dashboard',
      theme: ThemeData(
        primarySwatch: const MaterialColor(0xFF78BBF2, {
          50: Color(0xFFE3F2FD),
          100: Color(0xFFBBDEFB),
          200: Color(0xFF90CAF9),
          300: Color(0xFF64B5F6),
          400: Color(0xFF42A5F5),
          500: Color(0xFF78BBF2),
          600: Color(0xFF2196F3),
          700: Color(0xFF1E88E5),
          800: Color(0xFF1976D2),
          900: Color(0xFF1565C0),
        }),
      ),
      home: const GasSensorScreen(),
    );
  }
}

class GasSensorScreen extends StatefulWidget {
  const GasSensorScreen({super.key});

  @override
  _GasSensorScreenState createState() => _GasSensorScreenState();
}

class _GasSensorScreenState extends State<GasSensorScreen> {
  double gasLevel = 0;
  String statusText = "NodeMCU Not Active";
  Color statusColor = Colors.red;
  Timer? timer;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (timer) => fetchGasLevel());
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Future<void> fetchGasLevel() async {
    try {
      final response = await http.get(Uri.parse('http://192.168.140.247/'));
      if (response.statusCode == 200) {
        final level = double.tryParse(response.body.trim()) ?? 0;
        setState(() {
          gasLevel = level;
          statusText = "NodeMCU Active";
          statusColor = Colors.green;
        });
      } else {
        throw Exception("Failed to load data");
      }
    } catch (e) {
      setState(() {
        gasLevel = 0;
        statusText = "NodeMCU Not Active";
        statusColor = Colors.red;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        title: const Text('Gas Sensor Dashboard'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // const SizedBox(height: 20),
          // Text('$gasLevel ppm', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(statusText, style: TextStyle(fontSize: 18, color: statusColor)),
          const SizedBox(height: 30),
          Container(
            height: 250,
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 16),
            child: SfRadialGauge(
              axes: <RadialAxis>[
                RadialAxis(
                  minimum: 0,
                  maximum: 300,
                  ranges: <GaugeRange>[
                    GaugeRange(startValue: 0, endValue: 100, color: Colors.green),
                    GaugeRange(startValue: 100, endValue: 200, color: Colors.orange),
                    GaugeRange(startValue: 200, endValue: 300, color: Colors.red),
                  ],
                  pointers: <GaugePointer>[
                    NeedlePointer(value: gasLevel),
                  ],
                  annotations: <GaugeAnnotation>[
                    GaugeAnnotation(
                      widget: Container(
                        child: Text(
                          '$gasLevel ppm',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                      angle: 90,
                      positionFactor: 0.5,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.only(left: 5),
            alignment: Alignment.centerLeft,
            child: const Text(
              "Device Name",
              style: TextStyle(fontSize: 12),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            color: Colors.black,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.mic, color: Colors.white, size: 40),
                Icon(Icons.speaker, color: Colors.white, size: 40),
                Icon(Icons.location_on, color: Colors.white, size: 40),
                Icon(Icons.sim_card, color: Colors.white, size: 40),
                Icon(Icons.info, color: Colors.white, size: 40),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildAnimatedLabel("Real Time", 0),
              _buildAnimatedLabel("Record", 1),
              _buildAnimatedLabel("Message", 2),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedLabel(String text, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: Column(
          children: [
            Text(
              text,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (selectedIndex == index)
              Container(
                margin: const EdgeInsets.only(top: 2),
                height: 2.0,
                width: 40,
                color: Colors.black,
              ),
          ],
        ),
      ),
    );
  }
}

class GasSensorData extends ChangeNotifier {
  double _gasLevel = 0;
  String _statusText = "NodeMCU Not Active";
  Color _statusColor = Colors.red;

  double get gasLevel => _gasLevel;
  String get statusText => _statusText;
  Color get statusColor => _statusColor;

  Future<void> fetchGasLevel() async {
    try {
      final response = await http.get(Uri.parse('http://192.168.140.247/'));
      if (response.statusCode == 200) {
        final level = double.tryParse(response.body.trim()) ?? 0;
        _gasLevel = level;
        _statusText = "NodeMCU Active";
        _statusColor = Colors.green;
      } else {
        throw Exception("Failed to load data");
      }
    } catch (e) {
      _gasLevel = 0;
      _statusText = "NodeMCU Not Active";
      _statusColor = Colors.red;
    }
    notifyListeners();
  }
}