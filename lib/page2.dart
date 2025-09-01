import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 600;

          return SingleChildScrollView(
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                constraints: const BoxConstraints(maxWidth: 800),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 40),

                    // Profile Picture
                    const CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage("images/fotoprofil.jpg"),
                    ),
                    const SizedBox(height: 12),

                    // Name
                    const Text(
                      "M Arizqy Khylmi",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // About Card
                    _buildCard(
                      title: "About",
                      content:
                          "Halo, perkenalkan nama saya M Arizqy Khylmi. Saya seorang pelajar jurusan PPLG (Pengembangan Perangkat Lunak dan Gim) dengan ketertarikan di bidang pemrograman, desain, dan pengembangan aplikasi berbasis web maupun game.",
                      color: Colors.amber[200],
                      isMobile: isMobile,
                    ),

                    const SizedBox(height: 16),

                    // History Card
                    _buildCard(
                      title: "History",
                      content:
                          "Sejarah perangkat lunak dimulai dari abad ke-19 dengan konsep pemrograman oleh Charles Babbage dan Ada Lovelace, namun mulai berkembang pesat pada 1940-an bersamaan dengan komputer digital pertama. Pengembangan bahasa pemrograman seperti FORTRAN dan COBOL pada 1950-an dan 1960-an mempermudah pemrograman, diikuti munculnya komputer pribadi (PC) pada 1980-an yang memicu ledakan perangkat lunak komersial seperti Microsoft Windows. Hingga kini, perangkat lunak menjadi tulang punggung teknologi modern, dari sistem operasi hingga aplikasi cloud, bahkan mencakup kecerdasan buatan dan pengenalan suara",
                      color: Colors.white,
                      isMobile: isMobile,
                    ),

                    const SizedBox(height: 16),

                    // Skills Card
                    _buildCard(
                      title: "Skill",
                      content: "HTML\nCSS\nJavascript",
                      color: Colors.amber[200],
                      isMobile: isMobile,
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String content,
    required Color? color,
    required bool isMobile,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            isMobile ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            textAlign: isMobile ? TextAlign.start : TextAlign.center,
            style: const TextStyle(fontSize: 14, height: 1.5),
          ),
        ],
      ),
    );
  }
}
