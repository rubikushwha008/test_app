import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';

class WinnerPopup extends StatefulWidget {
  const WinnerPopup({super.key});

  @override
  State<WinnerPopup> createState() => _WinnerPopupState();
}

class _WinnerPopupState extends State<WinnerPopup> {
  late ConfettiController _confettiController;
  bool _showPopup = false;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _showWinnerPopup() {
    setState(() {
      _showPopup = true;
    });
    _confettiController.play();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Past Event History'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          _buildMainContent(),
          if (_showPopup) _buildPopupOverlay(context),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2,
              emissionFrequency: 0.2,
              numberOfParticles: 10,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showWinnerPopup,
        label: const Text("Show Winner"),
        icon: const Icon(Icons.celebration),
        backgroundColor: Colors.pink,
      ),
    );
  }

  Widget _buildMainContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('assets/images/eventhistory.png'),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Starbucks Mega Launch Raffle',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                _infoCard(),
                const SizedBox(height: 20),
                const Text(
                  'Winner Details',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                _buildWinnerCard(
                  context,
                  '1st Prize',
                  'Carlington Watch',
                  'Raghava',
                  '343333345',
                  'assets/images/profile1.png',
                ),
                const SizedBox(height: 16),
                _buildWinnerCard(
                  context,
                  '2nd Prize',
                  'Transcend 1TB External Hard disk',
                  'Raghava',
                  '343333345',
                  'assets/images/profile2.png',
                ),
                const SizedBox(height: 16),
                _buildWinnerCard(
                  context,
                  '3rd Prize',
                  'MI Earbuds',
                  'Raghava',
                  '343333345',
                  'assets/images/profile3.png',
                ),
                const SizedBox(height: 15),
                const CommonProximaNovaTextWidget(
                  text: 'Contest Photos',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 150,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 3,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          'assets/images/eventhistory.png',
                          width: 138,
                          height: 138,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'About the Contest',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const CommonProximaNovaTextWidget(
                  text:
                      'Starbucks invites you to an exciting Raffle Event where every sip brings you closer to amazing rewards! Don’t miss this chance to enjoy your favorite coffee and win exciting prizes!',
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Rules of the Contest',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const CommonProximaNovaTextWidget(
                  text:
                      'You should purchase a coffee at the Starbucks Dwaraka Nagar Branch (Minimum ₹199/-). To participate in this event, you need to upload the bill and order number.',
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopupOverlay(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.4),
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 30),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/smilyimage.png',
                height: 60,
                width: 60,
              ),
              const SizedBox(height: 16),
              const Text(
                'Hurray!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(fontSize: 13, color: Colors.black87),
                  children: [
                    TextSpan(text: 'You have won '),
                    TextSpan(
                      text: 'SONY PREMIUM SPEAKER',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.pink,
                      ),
                    ),
                    TextSpan(text: '\nfor the Starbucks Monthly Raffle event'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _showPopup = false;
                  });
                },
                child: const Text('Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _winnerTile(String prize, String name, String maskedNumber) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8.0),
    child: Row(
      children: [
        const CircleAvatar(radius: 16, child: Icon(Icons.person, size: 16)),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              prize,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              '$name  |  $maskedNumber',
              style: TextStyle(color: Colors.grey[700]),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _infoCard() {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.purple.shade100),
    ),
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    child: Column(
      children: [
        _infoRow(
          icon: Icons.emoji_events_outlined,
          label: "Contest Type",
          value: "Offline Event",
        ),

        Divider(thickness: 0.8, color: Color(0xFFEDE7F6)),
        // const SizedBox(height: 12),
        _infoRow(
          icon: Icons.calendar_today_outlined,
          label: "Contest Date",
          value: "22 Feb 2025 11:30 AM",
        ),
        Divider(thickness: 0.8, color: Color(0xFFEDE7F6)),
        // const SizedBox(height: 12),
        _infoRow(
          icon: Icons.location_on_outlined,
          label: "Location",
          value: "Dwaraka Nagar, Visakhapatnam",
          suffixIcon: Icons.navigation_outlined,
        ),
      ],
    ),
  );
}

Widget _infoRow({
  required IconData icon,
  required String label,
  required String value,
  IconData? suffixIcon,
}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.pink.shade50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.pink, size: 20),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 12, color: Colors.black54)),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
      if (suffixIcon != null)
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Image.asset(
            'assets/images/trafic.png',
            width: 20,
            height: 20,
            color: Colors.pink,
          ),
        ),
    ],
  );
}

Widget _buildWinnerCard(
  BuildContext context,
  String prize,
  String reward,
  String name,
  String billNo,
  String imagePath,
) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$prize : ',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            TextSpan(
              text: reward,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1D102F),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 8),
      Row(
        children: [
          CircleAvatar(radius: 24, backgroundImage: AssetImage(imagePath)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black,
                ),
              ),
              Text(
                'Bill No: $billNo',
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
