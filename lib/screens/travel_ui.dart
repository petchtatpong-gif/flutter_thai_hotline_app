import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class TravelUI extends StatelessWidget {
  const TravelUI({super.key});

  Future<void> _makePhoneCall(String number) async {
    final Uri url = Uri.parse('tel:$number');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> hotlines = [
      {'name': 'กรมทางหลวงชนบท (Department of Rural Roads)', 'number': '1145', 'image': 'assets/images/travel/travel_0.png'},
      {'name': 'ตำรวจท่องเที่ยว (Tourist Police)', 'number': '1155', 'image': 'assets/images/travel/travel_1.png'},
      {'name': 'ตำรวจทางหลวง (Highway Police)', 'number': '1193', 'image': 'assets/images/travel/travel_2.png'},
      {'name': 'ตำรวจจราจร (Traffic Police)', 'number': '1197', 'image': 'assets/images/travel/travel_3.png'},
      {'name': 'ขสมก. (BMTA)', 'number': '1348', 'image': 'assets/images/travel/travel_4.png'},
      {'name': 'บขส. (Transport Co. Ltd.)', 'number': '1561', 'image': 'assets/images/travel/travel_5.png'},
      {'name': 'กรมทางหลวง (Department of Highways)', 'number': '1596', 'image': 'assets/images/travel/travel_6.png'},
      {'name': 'การทางพิเศษแห่งประเทศไทย (EXAT)', 'number': '1555', 'image': 'assets/images/travel/travel_7.png'},
      {'name': 'กองทัพอากาศ (Royal Thai Air Force)', 'number': '1682', 'image': 'assets/images/travel/travel_8.png'},
      {'name': 'กองทัพเรือ (Royal Thai Navy)', 'number': '1681', 'image': 'assets/images/travel/travel_9.png'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Travel Hotlines'),
        centerTitle: true,
        backgroundColor: Colors.blue[800],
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
              ),
              title: Text(
                item['name'],
                style: GoogleFonts.kanit(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Hotline: ${item['number']}',
                style: GoogleFonts.kanit(),
              ),
              trailing: const Icon(Icons.phone, color: Colors.blue),
            ),
          );
        },
      ),
    );
  }
}
