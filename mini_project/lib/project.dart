import 'package:flutter/material.dart';

class Project extends StatelessWidget {
  const Project({super.key});

  @override
  Widget build(BuildContext context) {
    // TAMBAHKAN BARIS INI UNTUK MEMBUAT CONTROLLER-NYA
    final PageController _controller = PageController();

    return Scaffold(
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 20), // Saya tambah padding atas agar tidak kena status bar
            color: Colors.yellow,
            child: const Text("Welcome ", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),

          // PageView (Slider)
          Container(
            height: 200,
            color: Colors.grey,
            child: PageView(
              controller: _controller, 
              children: [
                Container(
                  color: Colors.red,
                  child: const Center(child: Text("welcome", style: TextStyle(fontSize: 30, color: Colors.white))),
                ),
                Container(
                  color: Colors.blue,
                  child: const Center(child: Text("welcome2", style: TextStyle(fontSize: 30, color: Colors.white))),
                ),
                Container(
                  color: Colors.green,
                  child: const Center(child: Text("welcome3", style: TextStyle(fontSize: 30, color: Colors.white))),
                ),
              ],
            ),
          ),

          // Menu bar
          Container(
            color: Colors.grey[300],
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                menuItem(Colors.yellow, "ji"),
                menuItem(Colors.green, "dua"),
                menuItem(Colors.pink, "tilu"),
                menuItem(Colors.orange, "opat"),
              ],
            ),
          ),

          // Dua Kotak Tengah (Expanded)
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.grey,
                    child: const Center(child: Text("Kiri")),
                  ),
                ),
                Expanded(
                  child: Container(
                    color: Colors.blue[300],
                    child: const Center(child: Text("Kanan")),
                  ),
                ),
              ],
            ),
          ),

          // Footer
          Container(
            height: 100,
            color: Colors.purple,
            child: const Center(child: Text("Footer", style: TextStyle(color: Colors.white))),
          ),
        ],
      ),
    );
  }

  // Fungsi pembantu biar kode Row menu bar tidak kepanjangan
  Widget menuItem(Color warna, String teks) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(teks),
    );
  }
}