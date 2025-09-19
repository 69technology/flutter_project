// beneficiaries_screen.dart
import 'package:flutter/material.dart';
import 'dashboards_screen.dart';

class BeneficiariesScreen extends StatelessWidget {
  const BeneficiariesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Beneficiaries'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => DashboardsScreen()),
          ),
        ),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        children: List.generate(6, (index) => Card(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                child: Text('${index + 1}'),
              ),
              SizedBox(height: 8),
              Text('Beneficiary ${index + 1}'),
            ],
          ),
        )),
      ),
    );
  }
}