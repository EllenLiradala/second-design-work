import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              ClipPath(
                clipper: CurveClipper(),
                child: Container(
                  width: double.infinity,
                  height: 160,
                  color: Colors.deepPurple,
                ),
              ),

              const Positioned(
                top: 60,
                child: CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 46,
                      backgroundImage: AssetImage('images/97354.jpg'),
                    ),
                ),
                ),            
              ],
          ),

          const SizedBox(height: 12),

          const Text(
            'Hellen Liradala',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text(
            'ellenliradala@gmail.com',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),

          const SizedBox(height: 20),

          const ListTile(
            leading: Icon(Icons.person_outline),
            title: Text('Personal Information'),
            trailing: Icon(Icons.chevron_right),
          ),
          const ListTile(
            leading: Icon(Icons.shield_outlined),
            title: Text('Security'),
            trailing: Icon(Icons.chevron_right),
          ),
          ListTile(
            leading: const Icon(Icons.notifications_none),
            title: const Text('Notifications'),
            trailing: Switch(
              value: true,
              activeColor: Colors.deepPurple,
              onChanged: (value) {},
            ),
          ),
          const ListTile(
            leading: Icon(Icons.dark_mode_outlined),
            title: Text('App Theme'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [Text('Light'), Icon(Icons.chevron_right)],
            ),
          ),
          const ListTile(
            leading: Icon(Icons.help_outline),
            title: Text('Help & Support'),
            trailing: Icon(Icons.chevron_right),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('About NBM'),
            trailing: Icon(Icons.chevron_right),
          ),
          const ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text('Logout', style: TextStyle(color: Colors.red)),
            trailing: Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}

class CurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 60);
    path.quadraticBezierTo(
      size.width / 2,
      size.height + 20,
      size.width,
      size.height - 60,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}