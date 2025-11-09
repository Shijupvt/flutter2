import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Employee Profiles",
      theme: ThemeData(primarySwatch: Colors.teal),
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Employee Profiles',
            style: TextStyle(letterSpacing: 3),
          ),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.all(8.0),
          children: const [
            EmployeeCard(
              name: "Aarav Sharma",
              role: "Software Engineer",
              salary: 85000,
              image: 'assets/images/aarav.jpg',
            ),
            EmployeeCard(
              name: "Priya Patel",
              role: "UI/UX Designer",
              salary: 75000,
              image: 'assets/images/emma.jpg',
            ),

            EmployeeCard(
              name: "Neha Singh",
              role: "Data Analyst",
              salary: 95000,
              image: 'assets/images/neha.jpg',
            ),
            EmployeeCard(
              name: "Vikram Das",
              role: "DevOps Engineer",
              salary: 105000,
              image: 'assets/images/vikram.jpg',
            ),

          ],
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class EmployeeCard extends StatelessWidget {
  final String name;
  final String role;
  final int salary;
  final String image;

  const EmployeeCard({
    super.key,
    required this.name,
    required this.role,
    required this.salary,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.teal.shade200),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: Image.asset(image, width: 80, height: 80, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  role,
                  style: const TextStyle(fontSize: 15, color: Colors.black87),
                ),
                const SizedBox(height: 6),
                Text(
                  "₹ $salary / month",
                  style: const TextStyle(fontSize: 14, color: Colors.black54),
                ),
                const SizedBox(height: 6),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("View Profile"),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}