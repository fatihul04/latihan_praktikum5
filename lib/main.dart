import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pertemuan 5',

      // LIGHT THEME
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
      ),

      // DARK THEME
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
      ),

      themeMode: ThemeMode.system,

      home: ProfilPage(),
    );
  }
}

class ProfilPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profil Saya'),
        centerTitle: true,
        actions: [IconButton(icon: Icon(Icons.settings), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // FOTO PROFIL
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/sample.jpeg'),
            ),

            SizedBox(height: 16),

            // NAMA
            Text(
              'C030324087 - M. Fatihul Ihsan Wibowo',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 8),

            // BIO
            Text(
              'Flutter Developer | Tech Enthusiast\nMahasiswa Teknik Informatika Poliban',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),

            SizedBox(height: 24),

            // INFO CARD
            _buildInfoCard(
              icon: Icons.email,
              title: 'Email',
              value: 'fatihul978@gmail.com',
            ),

            SizedBox(height: 12),

            _buildInfoCard(
              icon: Icons.phone,
              title: 'Telepon',
              value: '+62 831-5565-8230',
            ),

            SizedBox(height: 12),

            _buildInfoCard(
              icon: Icons.location_on,
              title: 'Lokasi',
              value: 'Banjarbaru, Indonesia',
            ),

            SizedBox(height: 12),

            _buildInfoCard(
              icon: Icons.web,
              title: 'Website',
              value: 'www.C030324087.com',
            ),

            SizedBox(height: 12),

            _buildInfoCard(
              icon: FontAwesomeIcons.instagram,
              title: 'Instagram',
              value: '@ftihulihsan',
            ),

            SizedBox(height: 24),

            // BUTTON
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.edit),
                    label: Text('Edit Profil'),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.logout),
                    label: Text('Logout'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}
