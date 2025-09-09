import 'package:flutter/material.dart';
import 'dart:math';
import 'login_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Common input border style
    final outlineBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: const BorderSide(width: 2.0, color: Colors.white70),
    );

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromRGBO(4, 2, 104, 1),
              Color.fromRGBO(20, 16, 180, 1),
              Color.fromRGBO(4, 2, 104, 1),
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Avatar
                  const CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage('assets/image/image.png'),
                  ),
                  const SizedBox(height: 20),

                  // Welcome Text
                  const Text(
                    "Welcome again, Rebecca\nPlease login to your account",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Email Field
                  TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: const Color(0xFF2C2C8A),
                      hintText: 'Your Email',
                      hintStyle: const TextStyle(color: Colors.white70),
                      prefixIcon: const Icon(Icons.email, color: Colors.white),
                      enabledBorder: outlineBorder,
                      focusedBorder: outlineBorder.copyWith(
                        borderSide: const BorderSide(color: Colors.white, width: 2.5),
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 20),

                  // Password Field
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: const Color(0xFF2C2C8A),
                      hintText: 'Your Password',
                      hintStyle: const TextStyle(color: Colors.white70),
                      prefixIcon: const Icon(Icons.lock, color: Colors.white),
                      enabledBorder: outlineBorder,
                      focusedBorder: outlineBorder.copyWith(
                        borderSide: const BorderSide(color: Colors.white, width: 2.5),
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),

                  const SizedBox(height: 30),

                  // Login Button
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DashboardsScreen(), // <-- Replace with your real dashboard screen
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'Login',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Forgot Password Button
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: Colors.white70,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DashboardsScreen extends StatelessWidget {
  const DashboardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.fromRGBO(4, 2, 104, 1),
                  Color.fromRGBO(20, 16, 180, 1),
                  Color.fromRGBO(4, 2, 104, 1),
                ],
              ),
            ),
          ),

          // Main content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 44),

                // Header Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    const CircleAvatar(
                      radius: 25,
                      foregroundImage: AssetImage('assets/image/image.png'),
                    ),
                  ],
                ),

                const SizedBox(height: 9),

                const Text(
                  'My Cards',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                // Card Widget
                Center(
                  child: Container(
                    height: 223,
                    width: 317,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color.fromRGBO(237, 33, 217, 1),
                          Color.fromRGBO(151, 13, 217, 1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 31.0, right: 21),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 25),
                          const Text(
                            'SuperBank',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              fontFamily: 'Montserrat',
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Transform.rotate(
                                angle: 90 * pi / 180,
                                child: const Icon(
                                  Icons.wifi_outlined,
                                  color: Colors.white54,
                                  size: 35,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 58),
                          const Text(
                            '0987 6543 2100 0000',
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                '11/16',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                              Image.asset(
                                'assets/image/mastercard.png',
                                width: 33,
                                height: 26,
                                fit: BoxFit.cover,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // Balance + Actions
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Balance',
                            style: TextStyle(
                              fontFamily: 'Montserrat',
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 7),
                          Text(
                            '\$5,640.00',
                            style: TextStyle(
                              fontFamily: 'Montserrat',
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    const IconMint(
                      theIcon: Icon(
                        Icons.history_outlined,
                        size: 20.5,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const IconMint(
                      theIcon: Icon(
                        Icons.transfer_within_a_station,
                        size: 20.5,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Bottom Sheet Section
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 435,
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                color: Color.fromRGBO(4, 2, 104, 1),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 23, right: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    Center(
                      child: Container(
                        height: 3,
                        width: 85,
                        decoration: const BoxDecoration(color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Today',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 34),

                    // Transactions
                    const TiledMan(
                      newIcon: Icons.transfer_within_a_station_outlined,
                      amount: '153.00',
                      colorMain: [
                        Color.fromRGBO(247, 158, 27, 1),
                        Color.fromRGBO(255, 95, 0, 1),
                      ],
                      receipient: 'Julian',
                      titleScript: 'Direct Transfer',
                    ),
                    const SizedBox(height: 21),
                    const TiledMan(
                      newIcon: Icons.movie_creation_outlined,
                      colorMain: [
                        Color.fromRGBO(82, 79, 210, 1),
                        Color.fromRGBO(20, 16, 180, 1),
                      ],
                      receipient: 'Online',
                      titleScript: 'Netflix',
                      amount: '-55.00',
                    ),
                    const SizedBox(height: 21),
                    const TiledMan(
                      newIcon: Icons.shopping_bag_outlined,
                      colorMain: [
                        Color.fromRGBO(207, 42, 221, 1),
                        Color.fromRGBO(151, 13, 217, 1),
                      ],
                      receipient: 'Online',
                      titleScript: 'Zara Shopping',
                      amount: '-327.00',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Transaction Tile Widget
class TiledMan extends StatelessWidget {
  final List<Color> colorMain;
  final String titleScript;
  final String receipient;
  final String amount;
  final IconData newIcon;
  const TiledMan({
    super.key,
    required this.colorMain,
    required this.receipient,
    required this.titleScript,
    this.amount = '',
    required this.newIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        MiniWidget(colorMan: colorMain, theIcon: newIcon),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titleScript,
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Text(
              receipient,
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const Spacer(),
        Text(
          amount.startsWith('-') ? amount : '+\$$amount',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

// Icon background gradient circle
class MiniWidget extends StatelessWidget {
  final List<Color> colorMan;
  final IconData theIcon;
  const MiniWidget({super.key, required this.colorMan, required this.theIcon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      width: 44,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colorMan,
        ),
      ),
      child: Icon(theIcon, size: 20, color: Colors.white),
    );
  }
}

// Reusable Icon Box
class IconMint extends StatelessWidget {
  final Icon theIcon;
  const IconMint({super.key, required this.theIcon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: Color.fromRGBO(82, 79, 210, 1)),
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromRGBO(4, 2, 104, 1),
      ),
      child: theIcon,
    );
  }
}


