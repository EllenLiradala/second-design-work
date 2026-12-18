import 'package:flutter/material.dart';

class Transfer extends StatelessWidget {
  final VoidCallback onBack;
  const Transfer({super.key, required this.onBack});


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: onBack,
           icon: const Icon(Icons.arrow_back)),

          const Text(
            'Transfer Money',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),

          // Tabs
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'To NBM Account',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('To Mobile Money'),
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Text('Recipient Bank'),
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            value: 'National Bank of Malawi',
            decoration: const InputDecoration(border: OutlineInputBorder()),
            items: const [
              DropdownMenuItem(
                value: 'National Bank of Malawi',
                child: Text('National Bank of Malawi'),
              ),
              DropdownMenuItem(
                value: 'Standard Bank',
                child: Text('Standard Bank'),
              ),
            ],
            onChanged: (value) {},
          ),

          const SizedBox(height: 16),

          const Text('Account Number'),
          const SizedBox(height: 6),
          const TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.person_outline),
              hintText: '0987654321',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          const Text('Account Name'),
          const SizedBox(height: 6),
          const TextField(
            readOnly: true,
            decoration: InputDecoration(
              hintText: 'Liwandira Phiri',
              filled: true,
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          const Text('Amount (MWK)'),
          const SizedBox(height: 6),
          const TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.payments_outlined),
              hintText: '50,000',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          const Text('Description (Optional)'),
          const SizedBox(height: 6),
          const TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.edit_note),
              hintText: 'Lunch',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 28),

          // Transfer button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              onPressed: () {},
              child: const Text('Transfer', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }
}