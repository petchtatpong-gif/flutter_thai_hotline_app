import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class EmgUI extends StatelessWidget {
  const EmgUI({super.key});

  Future<void> _makePhoneCall(String number) async {
    final Uri url = Uri.parse('tel:$number');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> hotlines = [
      {'name': 'Bangkok Emergency Medical Service Center', 'number': '1669', 'image': 'assets/images/emergency/emg_0.png'},
      {'name': 'Vajira Hospital', 'number': '1155', 'image': 'assets/images/emergency/emg_1.png'},
      {'name': 'Marine Police', 'number': '1196', 'image': 'assets/images/emergency/emg_2.png'},
      {'name': 'Royal Thai Police', 'number': '191', 'image': 'assets/images/emergency/emg_3.png'},
      {'name': 'Royal Thai Army', 'number': '1411', 'image': 'assets/images/emergency/emg_4.png'},
      {'name': 'National Institute for Emergency Medicine', 'number': '1669', 'image': 'assets/images/emergency/emg_5.png'},
      {'name': 'Royal Thai Navy', 'number': '1681', 'image': 'assets/images/emergency/emg_6.png'},
      {'name': 'Royal Thai Air Force', 'number': '1682', 'image': 'assets/images/emergency/emg_7.png'},
      {'name': 'Fire and Rescue', 'number': '199', 'image': 'assets/images/emergency/emg_8.png'},
      {'name': 'Department of Disaster Prevention and Mitigation', 'number': '1784', 'image': 'assets/images/emergency/emg_9.png'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Hotlines'),
        centerTitle: true,
        backgroundColor: Colors.red[700],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: hotlines.length,
        itemBuilder: (context, index) {
          final item = hotlines[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              onTap: () => _makePhoneCall(item['number']),
              leading: Image.asset(
                item['image'],
                width: 60,
                height: 60,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 60, color: Colors.grey),
              ),
              title: Text(
                item['name'],
                style: GoogleFonts.kanit(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Hotline: ${item['number']}',
                style: GoogleFonts.kanit(),
              ),
              trailing: const Icon(Icons.phone, color: Colors.red),
            ),
          );
        },
      ),
    );
  }
}
