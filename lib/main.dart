import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: Ground()));
}

class Ground extends StatefulWidget {
  const Ground({super.key});

  @override
  State<Ground> createState() => _GroundState();
}

class _GroundState extends State<Ground> {
  int runs = 0;
  int balls = 6;
  String statusMessage = "Tap to Bowl!";
  bool isOut = false;

  // Custom Color Palette
  final Color darkBlueBg = const Color(0xFF0F172A); // Deep Navy
  final Color cardBlue = const Color(0xFF1E293B); // Slate Blue
  final Color accentAmber = const Color(0xFFFFC107); // Cricket Gold
  final Color accentCyan = const Color(0xFF22D3EE); // Ball Blue

  void _playMove() {
    setState(() {
      if (balls > 0 && !isOut) {
        Random random = Random();
        int chance = random.nextInt(10);

        if (chance == 9) {
          // 10% chance of Wicket
          isOut = true;
          statusMessage = "WICKET! ☝️";
        } else {
          List<int> scoreOptions = [0, 1, 2, 3, 4, 6];
          int score = scoreOptions[random.nextInt(scoreOptions.length)];
          runs += score;
          balls -= 1;
          statusMessage = score == 0 ? "Dot Ball!" : "Shot! +$score";
        }
      }
    });
  }

  void _resetGame() {
    setState(() {
      runs = 0;
      balls = 6;
      isOut = false;
      statusMessage = "Ready for the next over?";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBlueBg,
      appBar: AppBar(
        title: const Text(
          "MINI CRICKET PRO",
          style: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: 1.5,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          children: [
            // Stats Row
            Row(
              children: [
                _buildImageStatCard(
                  "RUNS",
                  "$runs",
                  "assets/bat22.jpg",
                  accentAmber,
                ),
                const SizedBox(width: 15),
                _buildImageStatCard(
                  "BALLS",
                  "$balls",
                  "assets/ball3.png",
                  accentCyan,
                ),
              ],
            ),
            const Spacer(),

            // Status Message
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.03),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                isOut ? "OUT" : statusMessage,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w300,
                  color: isOut ? Colors.redAccent : Colors.white70,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),

            const Spacer(),

            // Action Button
            _buildMainButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildImageStatCard(
    String label,
    String value,
    String imgPath,
    Color themeColor,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: cardBlue,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            SizedBox(
              height: 70,
              width: 70,
              child: Image.asset(
                imgPath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.image_not_supported, color: themeColor),
              ),
            ),
            const SizedBox(height: 15),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 12,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              style: TextStyle(
                color: themeColor,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainButton() {
    bool canPlay = balls > 0 && !isOut;
    return SizedBox(
      width: double.infinity,
      height: 70,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: canPlay
              ? const Color(0xFF10B981)
              : Colors.orangeAccent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 8,
        ),
        onPressed: canPlay ? _playMove : _resetGame,
        child: Text(
          canPlay ? "HIT THE BALL" : "RESET GAME",
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}
