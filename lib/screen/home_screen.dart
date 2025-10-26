import 'package:flutter/material.dart';
import 'package:midterm_flutter_app/screen/login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _num1Controller = TextEditingController();
  final TextEditingController _num2Controller = TextEditingController();
  final TextEditingController _resultController = TextEditingController();

  double result = 0;

  void calculateTotal() {
    double num1 = double.tryParse(_num1Controller.text) ?? 0;
    double num2 = double.tryParse(_num2Controller.text) ?? 0;
    double sum = num1 + num2;

    setState(() {
      _resultController.text = sum.toStringAsFixed(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.calculate, size: 100, color: Colors.deepOrangeAccent),
              const SizedBox(height: 50),

              // Text('Home Page'),
              // const SizedBox(height: 40),
              TextField(
                controller: _num1Controller,
                decoration: InputDecoration(
                  labelText: '1st Number',
                  labelStyle: TextStyle(color: Colors.grey.shade700),
                  hintText: 'Enter 1st Number',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  fillColor: Colors.white,
                  filled: true,
                  prefixIcon: Icon(Icons.looks_one_outlined),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade300),
                    //borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade400),
                    //borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _num2Controller,
                decoration: InputDecoration(
                  labelText: '2nd Number',
                  labelStyle: TextStyle(color: Colors.grey.shade700),
                  hintText: 'Enter 2nd Number',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  fillColor: Colors.white,
                  filled: true,
                  prefixIcon: Icon(Icons.looks_two_outlined),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade300),
                    //borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade400),
                    //borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _resultController,
                decoration: InputDecoration(
                  labelText: 'Total',
                  labelStyle: TextStyle(color: Colors.grey.shade700),
                  hintText: 'Total Amount',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  fillColor: Colors.white,
                  filled: true,
                  prefixIcon: Icon(Icons.calculate_outlined),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.deepOrangeAccent),
                    //borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.deepOrangeAccent),
                    //borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: calculateTotal,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrangeAccent,
                  minimumSize: Size.fromHeight(50),
                ),
                child: Text('Compute', style: TextStyle(color: Colors.white)),
              ),

              const SizedBox(height: 70),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                child: Container(
                  height: 70,
                  width: 90,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.deepOrangeAccent),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout, color: Colors.deepOrangeAccent),
                      Text(
                        'Logout',
                        style: TextStyle(color: Colors.deepOrangeAccent),
                      ),
                    ],
                  ),
                ),
              ),

              // ElevatedButton(
              //   onPressed: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(builder: (context) => LoginScreen()),
              //     );
              //   },
              //   style: ElevatedButton.styleFrom(
              //     shape: LinearBorder(side: BorderSide(color: Colors.red)),
              //   ),
              //   child: Padding(
              //     padding: const EdgeInsets.all(8.0),
              //     child: Column(
              //       children: [
              //         Icon(Icons.logout),
              //         Text('Logout', style: TextStyle(color: Colors.white)),
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
