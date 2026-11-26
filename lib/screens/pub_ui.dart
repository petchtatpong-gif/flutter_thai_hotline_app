import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class PubUI extends StatelessWidget {
  const PubUI({super.key});

  Future<void> _makePhoneCall(String number) async {
    final Uri url = Uri.parse('tel:$number');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> hotlines = [
      {'name': 'Public Complaints', 'number': '1567', 'image': 'assets/images/pubutil/pub_0.png'},
      {'name': 'Immigration', 'number': '1178', 'image': 'assets/images/pubutil/pub_1.png'},
      {'name': 'Metropolitan Police', 'number': '1599', 'image': 'assets/images/pubutil/pub_2.png'},
      {'name': 'Government Services', 'number': '1111', 'image': 'assets/images/pubutil/pub_3.png'},
      {'name': 'Public Service 5', 'number': '0000', 'image': 'assets/images/pubutil/pub_4.png'},
      {'name': 'Public Service 6', 'number': '0000', 'image': 'assets/images/pubutil/pub_5.png'},
      {'name': 'Public Service 7', 'number': '0000', 'image': 'assets/images/pubutil/pub_6.png'},
      {'name': 'Public Service 8', 'number': '0000', 'image': 'assets/images/pubutil/pub_7.png'},
      {'name': 'Public Service 9', 'number': '0000', 'image': 'assets/images/pubutil/pub_8.png'},
      {'name': 'Public Service 10', 'number': '0000', 'image': 'assets/images/pubutil/pub_9.png'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Public Services'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: hotlines.length,
        itemBuilder: (context, index) {
          final item = hotlines[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              onTap: () => _makePhoneCall(item['number']),
              leading: Image.asset(
                item['image'],
                width: 60,
                height: 60,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 60),
              ),
              title: Text(item['name'], style: GoogleFonts.kanit(fontWeight: FontWeight.bold)),
              subtitle: Text(item['number'], style: GoogleFonts.kanit()),
              trailing: const Icon(Icons.phone, color: Colors.green),
            ),
          );
        },
      ),
    );
  }
}
