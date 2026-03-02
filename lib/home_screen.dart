import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFD700), // สีเหลืองตามภาพ
      body: InkWell(
        // ทำให้กดได้ทั้งหน้าเพื่อไปหน้าถัดไป
        onTap: () => Navigator.pushNamed(context, '/calculator'),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.yellow[200]?.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Image.network(
                      'https://cdn-icons-png.flaticon.com/512/3448/3448339.png',
                      height: 120,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "TAXI METER",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3243),
                      ),
                    ),
                    const Text(
                      "THAI FARE CALCULATOR",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.teal,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const CircularProgressIndicator(color: Colors.green),
              const Spacer(flex: 1),
              const Text(
                "ID: 6XXXXXXXXX",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const Text(
                "NAME: XXXX YYYYYYYYY",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
