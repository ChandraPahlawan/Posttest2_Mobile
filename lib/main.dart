import 'package:flutter/material.dart';

void main() {
  runApp(SentuhTanahkuApp());
}

class SentuhTanahkuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
} 

// HALAMAN 1
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[800],
        title: Text("Sentuh Tanahku"),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text("Login", style: TextStyle(color: Colors.white)),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner
            Container(
              margin: EdgeInsets.all(10),
              height: 150,
              color: Colors.grey[300],
              alignment: Alignment.center,
              child: Text("Banner"),
            ),

            // Tombol layanan
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  layananButton(context, "Cari Bidang", CariBidangPage()),
                  layananButton(context, "Cari Berkas", CariBerkasPage()),
                  layananButton(context, "Antrian Online", null),
                  layananButton(context, "Swaplotting", null),
                  layananButton(context, "Info Layanan", null),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Laci
            Text("Laci", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                menuLaci("Sertipikatku"),
                menuLaci("Aktaku"),
                menuLaci("Berkasku"),
              ],
            ),

            SizedBox(height: 20),

            // Siaran Pers (scroll horizontal)
            Text("Siaran Pers", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  kotakGambar(),
                  SizedBox(width: 10),
                  kotakGambar(),
                  SizedBox(width: 10),
                  kotakGambar(),
                  SizedBox(width: 10),
                  kotakGambar(),
                  SizedBox(width: 10),
                  kotakGambar(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget layananButton(BuildContext context, String text, Widget? page) {
    return GestureDetector(
      onTap: () {
        if (page != null) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        }
      },
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: CustomPaint(painter: CrossPainter()),
          ),
          SizedBox(height: 5),
          Text(text, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget menuLaci(String text) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomPaint(painter: CrossPainter()),
        ),
        SizedBox(height: 5),
        Text(text, style: TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget kotakGambar() {
    return Container(
      width: 120,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(8),
      ),
      child: CustomPaint(painter: CrossPainter()),
    );
  }
}

// PAINTER UNTUK SILANG 
class CrossPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black54
      ..strokeWidth = 2;

    // Gambar tanda silang
    canvas.drawLine(Offset(5, 5), Offset(size.width - 5, size.height - 5), paint);
    canvas.drawLine(Offset(size.width - 5, 5), Offset(5, size.height - 5), paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

// HALAMAN 2  
class CariBidangPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lokasi Bidang"), backgroundColor: Colors.grey[800]),
      body: Column(
        children: [
          // Map dummy
          Container(
            height: 200,
            color: Colors.grey[400],
            alignment: Alignment.center,
            child: Text("Map Bidang Tanah"),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(16),
              children: [
                ToggleButtons(
                  children: [Text("Sertifikat Analog"), Text("Sertifikat Elektronik")],
                  isSelected: [true, false],
                  onPressed: (index) {},
                ),
                SizedBox(height: 10),
                dropdownField("Jenis Hak"),
                dropdownField("Kantor Pertanahan"),
                dropdownField("Desa/Kelurahan"),
                textField("Nomor Hak Sertipikat"),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[800]),
                  child: Text("Cari bidang tanah"),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget dropdownField(String label) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black54),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(label, style: TextStyle(color: Colors.black54)),
    );
  }

  Widget textField(String hint) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black54),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(hint, style: TextStyle(color: Colors.black54)),
    );
  }
}

// HALAMAN 3 
class CariBerkasPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cari Berkas"), backgroundColor: Colors.grey[800]),
      body: Center( // supaya berada di tengah
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              dropdownField("Kantor Pertanahan"),
              textField("Nomor Berkas"),
              textField("Tahun"),
              textField("Captcha"),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[800]),
                child: Text("Cari Berkas"),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget dropdownField(String label) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black54),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(label, style: TextStyle(color: Colors.black54)),
    );
  }

  Widget textField(String hint) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black54),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(hint, style: TextStyle(color: Colors.black54)),
    );
  }
}
