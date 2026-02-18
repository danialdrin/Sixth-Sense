import 'package:flutter/material.dart';

// Widget that represents the Profile page of the application
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

// State class for ProfilePage that handles the UI and logic
class _ProfilePageState extends State<ProfilePage> with SingleTickerProviderStateMixin {
  // Animation controller
  late AnimationController _controller;
  final String email = "deepcs0xx@rmkcet.ac.in";
  final double containerWidth = 160.0;
  final double animationDistance = 200.0; // Reduced for smoother transition

  @override
  void initState() {
    super.initState();
    // Initialize animation controller
    _controller = AnimationController(
      duration: const Duration(seconds: 8), // Increased duration
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose(); // Clean up the controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App bar with title and settings icon
      appBar: AppBar(
        actions: [
          // Settings icon
          IconButton(
            icon: const Icon(Icons.settings),
            iconSize: 24,
            onPressed: () {
              // Add settings functionality here
            },
          ),
          const SizedBox(width: 20),
        ],
        backgroundColor: const Color(0xFFD9D9D9),
      ),
      // Scrollable body content
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Profile section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  // Profile picture
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.asset(
                        'assets/images/profile.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.person,
                            size: 40,
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  // User name and email
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "DEEPAK",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      SizedBox(
                        height: 20,
                        width: containerWidth,
                        child: ShaderMask(
                          shaderCallback: (Rect bounds) {
                            return const LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Colors.black,
                                Colors.black,
                                Colors.transparent,
                              ],
                              stops: [0.0, 0.95, 1.0],
                            ).createShader(bounds);
                          },
                          blendMode: BlendMode.dstIn,
                          child: ClipRect(
                            child: AnimatedBuilder(
                              animation: _controller,
                              builder: (context, child) {
                                final emailWidth = email.length * 5.0;
                                const spacing = 15.0;
                                final totalWidth = emailWidth + spacing;
                                final position = -(_controller.value * totalWidth);
                                
                                return Transform.translate(
                                  offset: Offset(position, 0),
                                  child: Row(
                                    children: List.generate(
                                      10,
                                      (index) => Padding(
                                        padding: const EdgeInsets.only(right: 15),
                                        child: Text(
                                          email,
                                          style: const TextStyle(
                                            color: Colors.black54,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            // User details sections
            // Mobile section (removed email section)
            const Padding(
              padding: EdgeInsets.fromLTRB(30, 30, 0, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.call,
                        size: 40,
                      ),
                      SizedBox(width: 5),
                      Text(
                        "Mobile",
                        style: TextStyle(
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "6232482034",
                    style: TextStyle(
                      fontSize: 20,
                    ),
                  )
                ],
              ),
            ),
            // Purpose section
            const Padding(
              padding: EdgeInsets.fromLTRB(30, 30, 0, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.personal_injury,
                        size: 40,
                      ),
                      SizedBox(width: 5),
                      Text(
                        "Purpose",
                        style: TextStyle(
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "Anosmic",
                    style: TextStyle(
                      fontSize: 20,
                    ),
                  )
                ],
              ),
            ),
            // Location section
            const Padding(
              padding: EdgeInsets.fromLTRB(30, 30, 0, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 40,
                      ),
                      SizedBox(width: 5),
                      Text(
                        "Location",
                        style: TextStyle(
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "Puduvoyal, Chennai, Tamil Nadu",
                    style: TextStyle(
                      fontSize: 20,
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
} 