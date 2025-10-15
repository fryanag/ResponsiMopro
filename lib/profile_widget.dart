import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔹 Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.jpeg',
              fit: BoxFit.cover,
            ),
          ),

          // 🔹 Overlay gradient kuning agar jelas kelihatan
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFFEB3B), // Kuning terang di atas
                  Color(0x00FFFF00), // Transparan di tengah
                  Color(0xFF000000), // Hitam pekat di bawah
                ],
                stops: [0.0, 0.4, 1.0],
              ),
            ),
          ),

          // 🔹 Layer transparan tambahan biar teks tetap kebaca
          Container(
            color: Colors.black.withOpacity(0.45),
          ),

          // 🔹 Konten utama
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 60),

                // Foto profil
                CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.grey[800],
                  backgroundImage: const AssetImage('assets/images/ME.jpeg'),
                ),
                const SizedBox(height: 10),

                // Nama & fakultas
                const Text(
                  'Teknik Informatika',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Fakultas Vokasi',
                  style: TextStyle(color: Colors.white70),
                ),

                const SizedBox(height: 30),

                // Kartu data diri
                buildInfoCard(Icons.person, 'Nama', 'Fryana Gultom'),
                buildInfoCard(Icons.numbers, 'NIM', '241712054'),
                buildInfoCard(Icons.home, 'Kom', 'B1'),
                buildInfoCard(Icons.email, 'Email', 'fryanagultom@gmail.com'),

                const SizedBox(height: 20),

                // 🔹 Kotak hobi/skill grid
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 4,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    children: [
                      buildGridItem(Icons.palette, 'Kegemaran'),
                      buildGridItem(Icons.code, 'Skill'),
                      buildGridItem(Icons.music_note, 'Musik'),
                      buildGridItem(Icons.sports_soccer, 'Olahraga'),
                      buildGridItem(Icons.videogame_asset, 'Game'),
                      buildGridItem(Icons.flight, 'Travel'),
                      buildGridItem(Icons.restaurant, 'Masak'),
                      buildGridItem(Icons.camera_alt, 'Foto'),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 🔹 Tombol edit
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amberAccent,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 10,
                      shadowColor: Colors.yellowAccent,
                    ),
                    onPressed: () {},
                    child: const Text(
                      'Edit Profile',
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔸 Info Card (Nama, NIM, dst)
  static Widget buildInfoCard(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFFF176), // kuning muda
              Color(0xFFFFC107), // kuning oranye
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.yellow.withOpacity(0.5),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ListTile(
          leading: Icon(icon, color: Colors.black),
          title: Text(
            title,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            value,
            style: const TextStyle(color: Colors.black87),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, color: Colors.black),
        ),
      ),
    );
  }

  // 🔸 Kotak grid
  static Widget buildGridItem(IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFFF59D), // kuning lembut
            Color(0xFFFFB300), // oranye kuning pekat
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.yellow.withOpacity(0.5),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.black, size: 28),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
