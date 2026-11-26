import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class BankUI extends StatelessWidget {
  const BankUI({super.key});

  Future<void> _makePhoneCall(String number) async {
    final Uri url = Uri.parse('tel:$number');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> bankHotlines = [
      {'name': 'ธนาคารกรุงเทพ', 'number': '1333', 'image': 'assets/images/bank/bank_0.png'},
      {'name': 'ธนาคารทหารไทย', 'number': '1558', 'image': 'assets/images/bank/bank_1.png'},
      {'name': 'ธนาคารกรุงศรีอยุธยา', 'number': '1572', 'image': 'assets/images/bank/bank_2.png'},
      {'name': 'ธนาคารสแตนดาร์ดชาร์เตอร์ด (ไทย)', 'number': '1595', 'image': 'assets/images/bank/bank_3.png'},
      {'name': 'ธนาคารธนชาต', 'number': '1770', 'image': 'assets/images/bank/bank_4.png'},
      {'name': 'ธนาคารกรุงไทย', 'number': '021111111', 'image': 'assets/images/bank/bank_5.png'},
      {'name': 'ธนาคารเกียรตินาคิน', 'number': '021655555', 'image': 'assets/images/bank/bank_6.png'},
      {'name': 'ธนาคารยูโอบี', 'number': '022851555', 'image': 'assets/images/bank/bank_7.png'},
      {'name': 'ธนาคารแลนด์ แอนด์ เฮ้าส์', 'number': '023590000', 'image': 'assets/images/bank/bank_8.png'},
      {'name': 'ธนาคารซีไอเอ็มบี ไทย', 'number': '026295588', 'image': 'assets/images/bank/bank_9.png'},
      {'name': 'ธนาคารไอซีบีซี (ไทย)', 'number': '026295588', 'image': 'assets/images/bank/bank_10.png'},
      {'name': 'ธนาคารทิสโก้', 'number': '026336000', 'image': 'assets/images/bank/bank_11.png'},
      {'name': 'ธนาคารไทยเครดิต เพื่อรายย่อย', 'number': '026975454', 'image': 'assets/images/bank/bank_12.png'},
      {'name': 'ธนาคารไทยพาณิชย์', 'number': '027777777', 'image': 'assets/images/bank/bank_13.png'},
      {'name': 'ธนาคารกสิกรไทย', 'number': '028888888', 'image': 'assets/images/bank/bank_14.png'},
      {'name': 'ธนาคารออมสิน', 'number': '1115', 'image': 'assets/images/bank/bank_15.png'},
      {'name': 'ธนาคารอิสลามแห่งประเทศไทย', 'number': '1302', 'image': 'assets/images/bank/bank_16.png'},
      {'name': 'บรรษัทตลาดรองสินเชื่อที่อยู่อาศัย', 'number': '1357', 'image': 'assets/images/bank/bank_17.png'},
      {'name': 'ธนาคารเพื่อการส่งออกและนำเข้าแห่งประเทศไทย', 'number': '022712929', 'image': 'assets/images/bank/bank_18.png'},
      {'name': 'ธนาคารเพื่อการเกษตรและสหกรณ์การเกษตร', 'number': '025550555', 'image': 'assets/images/bank/bank_19.png'},
      {'name': 'บรรษัทตลาดรองสินเชื่อที่อยู่อาศัย', 'number': '026183666', 'image': 'assets/images/bank/bank_20.png'},
      {'name': 'ธนาคารอาคารสงเคราะห์', 'number': '026459000', 'image': 'assets/images/bank/bank_21.png'},
      {'name': 'บรรษัทประกันสินเชื่ออุตสาหกรรมขนาดย่อม', 'number': '028909999', 'image': 'assets/images/bank/bank_22.png'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Banking Hotlines'),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: bankHotlines.length,
        itemBuilder: (context, index) {
          final item = bankHotlines[index];
          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListTile(
              onTap: () => _makePhoneCall(item['number']),
              title: Text(
                item['name'],
                style: GoogleFonts.kanit(fontSize: 12, fontWeight: FontWeight.bold),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                'Hotline: ${item['number']}',
                style: GoogleFonts.kanit(fontSize: 10),
              ),
              leading: Image.asset(
                item['image'],
                width: 40,
                height: 40,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 40),
              ),
            ),
          );
        },
      ),
    );
  }
}
