import 'package:flutter/material.dart';

class Transactions extends StatelessWidget {
  const Transactions({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Transactions',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),

          
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('All', style: TextStyle(color: Colors.white)),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('Income'),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('Expenses'),
              ),
            ],
          ),

          const SizedBox(height: 20),


          const Text(
            'Today',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const ListTile(
            leading: Icon(Icons.arrow_downward, color: Colors.green),
            title: Text('Received from Chisomo'),
            subtitle: Text('16:30'),
            trailing: Text(
              '+ MWK 200,000',
              style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
            ),
          ),
          const ListTile(
            leading: Icon(Icons.bolt, color: Colors.orange),
            title: Text('Electricity (ESCOM)'),
            subtitle: Text('14:05'),
            trailing: Text(
              '- MWK 54,000',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 16),


          const Text(
            'Yesterday',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const ListTile(
            leading: Icon(Icons.water_drop, color: Colors.blue),
            title: Text('Water (LWB)'),
            subtitle: Text('18:20'),
            trailing: Text(
              '- MWK 18,500',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const ListTile(
            leading: Icon(Icons.shopping_cart, color: Colors.red),
            title: Text('Chipiku Store'),
            subtitle: Text('13:10'),
            trailing: Text(
              '- MWK 75,000',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            'Dec 10',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const ListTile(
            leading: Icon(Icons.phone_android, color: Colors.red),
            title: Text('Airtel Top Up'),
            subtitle: Text('20:10'),
            trailing: Text(
              '- MWK 5,000',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const ListTile(
            leading: Icon(Icons.swap_horiz, color: Colors.deepPurple),
            title: Text('Transfer to Savings'),
            subtitle: Text('09:00'),
            trailing: Text(
              '- MWK 100,000',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}