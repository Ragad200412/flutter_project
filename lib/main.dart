import 'package:flutter/material.dart';

void main() {
  runApp(PharmacyApp());
}

class PharmacyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Pharmacy App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<String> medicines = [
    "Paracetamol",
    "Amoxicillin",
    "Vitamin C",
    "Ibuprofen",
    "Aspirin",
    "Cough Syrup",
    "Panadol",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("صيدلية الشفاء"), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Center + Padding + Text
            Center(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  "مرحباً بكم في صيدلية الشفاء",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            // Row + Expanded + Flexible
            Row(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.teal[100],
                    height: 60,
                    child: Center(child: Text("توصيل مجاني")),
                  ),
                ),
                Flexible(
                  child: Container(
                    color: Colors.teal[300],
                    height: 60,
                    child: Center(child: Text("خدمة 24 ساعة")),
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),

            // Stack + Positioned
            Stack(
              children: [
                Container(
                  height: 120,
                  width: double.infinity,
                  color: Colors.teal[50],
                ),
                Positioned(
                  top: 40,
                  left: 20,
                  child: Text(
                    "خصومات تصل إلى 30%",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                Positioned(
                  right: 10,
                  bottom: 10,
                  child: Icon(Icons.local_offer, color: Colors.red, size: 40),
                ),
              ],
            ),

            SizedBox(height: 10),

            // Wrap
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(label: Text("مسكنات")),
                Chip(label: Text("مضادات حيوية")),
                Chip(label: Text("فيتامينات")),
                Chip(label: Text("مكملات")),
                Chip(label: Text("معدات طبية")),
              ],
            ),

            SizedBox(height: 10),

            // ListView داخل Container مع ارتفاع محدود
            Container(
              height: 180,
              child: ListView.builder(
                itemCount: medicines.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: Icon(Icons.medical_services, color: Colors.teal),
                      title: Text(medicines[index]),
                      trailing: Icon(Icons.add_shopping_cart),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 10),

            // GridView داخل Container
            Container(
              height: 200,
              child: GridView.count(
                crossAxisCount: 2,
                children: [
                  Card(child: Center(child: Text("قسم الأطفال"))),
                  Card(child: Center(child: Text("قسم الفيتامينات"))),
                  Card(child: Center(child: Text("قسم المسكنات"))),
                  Card(child: Center(child: Text("قسم المضادات"))),
                ],
              ),
            ),

            SizedBox(height: 10),

            // Align
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                "جميع الحقوق محفوظة © 2025",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
