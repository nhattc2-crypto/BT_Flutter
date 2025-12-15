import 'package:flutter/material.dart';

class MyHomePlace extends StatelessWidget {
  const MyHomePlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Đánh giá địa điểm"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false, 
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView(
        children: [block1(), block2(), block3(), block4()],
      ),
    );
  }

  // 🏞️ Hình ảnh địa điểm
  Widget block1() {
    const src =
        "https://images.unsplash.com/photo-1755899850036-084006cbc1c2?q=80&w=844&auto=format&fit=crop";
    return Image.network(
      src,
      height: 240,
      fit: BoxFit.cover,
    );
  }

  // 📍 Tên địa điểm + rating
  Widget block2() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Oeschinen Lake Campground",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 6),
                Text(
                  "Kandersteg, Switzerland",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          const Icon(Icons.star, color: Colors.redAccent),
          const SizedBox(width: 4),
          const Text("4.1"),
        ],
      ),
    );
  }

  // ☎️ CALL - ROUTE - SHARE
  Widget block3() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildButton(Icons.call, "CALL"),
          _buildButton(Icons.near_me, "ROUTE"),
          _buildButton(Icons.share, "SHARE"),
        ],
      ),
    );
  }

  Widget _buildButton(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.blueAccent),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: Colors.blueAccent,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  // 📖 Mô tả chi tiết
  Widget block4() {
    const data =
        "Lake Oeschinen lies at the foot of the Blüemlisalp in the Bernese Alps. "
        "Situated 1,578 meters above sea level, it is one of the larger Alpine Lakes. "
        "A gondola ride from Kandersteg, followed by a half-hour walk through pastures "
        "and pine forest, leads you to the lake, which warms to 20°C in the summer. "
        "Activities enjoyed here include rowing and riding the summer toboggan run.";

    return const Padding(
      padding: EdgeInsets.all(24.0),
      child: Text(
        data,
        style: TextStyle(height: 1.5, fontSize: 15),
        softWrap: true,
      ),
    );
  }
}
