import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _distController = TextEditingController();
  final _timeController = TextEditingController();

  double totalFare = 0.0;
  double distFareOnly = 0.0;
  double timeFareOnly = 0.0;

  void calculate() {
    double distance = double.tryParse(_distController.text) ?? 0;
    double time = double.tryParse(_timeController.text) ?? 0;
    double fare = 35.0; // กม. แรก 35 บาท

    if (distance > 1) {
      double d = distance;
      if (d > 80) {
        fare += (d - 80) * 10.50;
        d = 80;
      }
      if (d > 60) {
        fare += (d - 60) * 9.00;
        d = 60;
      }
      if (d > 40) {
        fare += (d - 40) * 8.50;
        d = 40;
      }
      if (d > 20) {
        fare += (d - 20) * 8.00;
        d = 20;
      }
      if (d > 10) {
        fare += (d - 10) * 7.00;
        d = 10;
      }
      if (d > 1) {
        fare += (d - 1) * 6.50;
      }
    }

    setState(() {
      distFareOnly = fare;
      timeFareOnly = time * 3.00;
      totalFare = distFareOnly + timeFareOnly;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            Image.network(
              'https://cdn-icons-png.flaticon.com/512/3448/3448339.png',
              height: 70,
            ),
            const Text(
              "คำนวณค่าแท็กซี่",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
            const SizedBox(height: 30),
            _buildInput("ระยะทาง (กิโลเมตร)", _distController),
            const SizedBox(height: 15),
            _buildInput("เวลารถติด (นาที)", _timeController),
            const SizedBox(height: 25),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: calculate,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: const EdgeInsets.all(15),
                    ),
                    child: const Text(
                      "คำนวณราคา",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      _distController.clear();
                      _timeController.clear();
                      setState(() {
                        totalFare = 0;
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.all(15),
                      side: const BorderSide(color: Colors.red),
                    ),
                    child: const Text(
                      "ล้างค่า",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            _buildResultBox(),
            const SizedBox(height: 40),
            const Text("ID: 6XXXXXXXXX"),
            const Text("NAME: XXXX YYYYYYYYY"),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            filled: true,
            fillColor: Color(0xFFF2F2F2),
            border: InputBorder.none,
          ),
        ),
      ],
    );
  }

  Widget _buildResultBox() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2D3243),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          const Text(
            "ค่าโดยสารโดยประมาณ",
            style: TextStyle(color: Colors.white70),
          ),
          Text(
            totalFare.toStringAsFixed(2),
            style: const TextStyle(
              color: Colors.yellow,
              fontSize: 45,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text("บาท", style: TextStyle(color: Colors.yellow)),
          const Divider(color: Colors.white24, height: 30),
          _resRow("ค่าโดยสารตามระยะทาง", distFareOnly),
          _resRow("ค่ารถติด (นาที)", timeFareOnly),
        ],
      ),
    );
  }

  Widget _resRow(String title, double val) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
          Text(
            "${val.toStringAsFixed(2)} ฿",
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
