import 'package:flutter/material.dart';

class Thedashboard extends StatelessWidget {
  const Thedashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'N3',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      color: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'National Bank of Malawi',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  const Icon(Icons.notifications),
                  const SizedBox(width: 12),
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage('images/97354.jpg'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Good evening',
                style: TextStyle(fontSize: 14),
              ),
              const Text(
                'Hellen Liradala',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Main Account', style: TextStyle(color: Colors.white)),
                SizedBox(height: 8),
                Text(
                  'MWK 1,250,000',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Account No. 1234567890',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(12)
                    ),
                    child: const Icon(Icons.send, color: Colors.white),
                  ),

                  const SizedBox(height: 6,),
                  const Text('Send')
                  ],
                ),

               Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(12)
                    ),
                         child: const Icon(Icons.add, color: Colors.white), 
                  ),
                     const SizedBox(height: 6,),
                     const Text('Top Up')
                  ],
                ),

              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 245, 189, 245),
                      borderRadius: BorderRadius.circular(12)
                    ),
                     child: Icon(Icons.receipt_long, color: Colors.deepPurple),
                  ),

                   const  SizedBox(height: 6,),
                   const Text('Pay Bills')
                 ],
                ),

                Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 245, 189, 245),
                      borderRadius: BorderRadius.circular(12)
                    ),
                     child: Icon(Icons.qr_code_scanner, color: Colors.deepPurple),
                  ),

                   const  SizedBox(height: 6,),
                   const Text('Scan')
                 ],
                ),
            ],
          ),

          const SizedBox(height: 24),


          const Text(
            'Recent Transactions',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          const ListTile(
            leading: Icon(Icons.bolt, color: Colors.orange),
            title: Text('Electricity (ESCOM)'),
            subtitle: Text('Today, 16:20'),
            trailing: Text('-MWK 54,000'),
          ),
          const ListTile(
            leading: Icon(Icons.water_drop, color: Colors.blue),
            title: Text('Water (LWB)'),
            subtitle: Text('Today, 14:05'),
            trailing: Text('-MWK 18,500'),
          ),
          const ListTile(
            leading: Icon(Icons.arrow_downward, color: Colors.green),
            title: Text('Received from Hellen'),
            subtitle: Text('Today, 10:30'),
            trailing: Text('+MWK 200,000'),
          ),

           Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 245, 189, 245),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Save for your goals',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}