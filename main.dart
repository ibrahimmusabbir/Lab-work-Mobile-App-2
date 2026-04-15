import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SecondaryNumbersUI(),
    );
  }
}

class SecondaryNumbersUI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0F2A2E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            // ✅ Scroll fix
            children: [
              Text(
                "Secondary Numbers",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),

              buildCard("+1 (555) 987-6543", "Home • Added 2mo ago"),
              buildCard("+44 20 7123 4567", "Work • Unverified"),
              buildCard("+1 (555) 987-6543", "Home • Added 2mo ago"),
              buildCard("+1 (555) 987-6543", "Home • Added 2mo ago"),
              buildCard("+1 (555) 987-6543", "Home • Added 2mo ago"),
              buildCard("+1 (555) 987-6543", "Home • Added 2mo ago"),
              buildCard("+1 (555) 987-6543", "Home • Added 2mo ago"),
              buildCard("+1 (555) 987-6543", "Home • Added 2mo ago"),
              buildCard("+1 (555) 987-6543", "Home • Added 2mo ago"),
              buildCard("+1 (555) 987-6543", "Home • Added 2mo ago"),
              buildCard("+1 (555) 987-6543", "Home • Added 2mo ago"),
              buildCard("+1 (555) 987-6543", "Home • Added 2mo ago"),
              buildCard("+1 (555) 987-6543", "Home • Added 2mo ago"),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCard(String number, String subtitle) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 6),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Color(0xFF132F33),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black54,
                offset: Offset(4, 4),
                blurRadius: 10,
              ),
              BoxShadow(
                color: Colors.white10,
                offset: Offset(-4, -4),
                blurRadius: 10,
              ),
            ],
          ),
          child: Row(
            children: [
              // Phone icon
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF1C3F44),
                ),
                child: Icon(Icons.phone, color: Colors.white70),
              ),

              SizedBox(width: 16),

              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      number,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: TextStyle(color: Colors.white60, fontSize: 14),
                    ),
                  ],
                ),
              ),

              // Icons
              Row(
                children: [
                  Icon(Icons.edit, color: Colors.white70),
                  SizedBox(width: 16),
                  Icon(Icons.delete, color: Colors.white70),
                ],
              ),
            ],
          ),
        ),

        // ✅ Bottom thin white shade (left & right)
        Row(
          children: [
            Expanded(
              child: Container(
                height: 2,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.white30, Colors.transparent],
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Container(
                height: 2,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.transparent, Colors.white30],
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 18),
      ],
    );
  }
}
