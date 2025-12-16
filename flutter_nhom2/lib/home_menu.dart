import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_nhom2/BT_7/form_dang_nhap.dart';
import 'package:flutter_nhom2/BT_1/my_home_place.dart';
import 'package:flutter_nhom2/BT_2/danh_sach.dart';
import 'package:flutter_nhom2/BT_3/man_hinh_di_dong.dart';
import 'package:flutter_nhom2/BT_4/change_colour_app.dart';
import 'package:flutter_nhom2/BT_5/counter_app.dart';
import 'package:flutter_nhom2/BT_8/form_chi_so_bmi.dart';
import 'package:flutter_nhom2/BT_9/form_gui_phan_hoi.dart';
import 'package:flutter_nhom2/BT_6/form_dang_ky.dart';
import 'package:flutter_nhom2/BT_12/logn_profile.dart';
import 'package:flutter_nhom2/BT_10/my_product.dart';
import 'package:flutter_nhom2/BT_11/news_main.dart';

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  final String githubUrl = 'https://github.com/nhattc2-crypto/BT_Flutter';

  Future<void> _openGitHub() async {
    final uri = Uri.parse(githubUrl);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Không mở được $githubUrl');
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text(
            'Danh sách bài tập Flutter',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(color: Colors.blueAccent),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text(
                      'Nhóm 2 - Flutter App',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Chọn bài tập để xem',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 10),


                    GestureDetector(
                      onTap: _openGitHub,
                      child: Text(
                        githubUrl,
                        style: const TextStyle(
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              menuItem(context, Icons.star, 'Bài 1 - Đánh giá địa điểm', const MyHomePlace()),
              menuItem(context, Icons.menu, 'Bài 2 - Danh sách nhóm', const MyPlace()),
              menuItem(context, Icons.place, 'Bài 3 - Danh sách địa danh', const Manhinhdidong()),
              menuItem(context, Icons.palette, 'Bài 4 - Ứng dụng đổi màu', const ChangeColorApp()),
              menuItem(context, Icons.exposure, 'Bài 5 - Ứng dụng đếm số', const CounterApp()),
              menuItem(context, Icons.app_registration, 'Bài 6 - Form đăng ký', const FormDangKy()),
              menuItem(context, Icons.login, 'Bài 7 - Form đăng nhập', const FormDangNhap()),
              menuItem(context, Icons.calculate, 'Bài 8 - Tính chỉ số BMI', const FormBMI()),
              menuItem(context, Icons.feedback, 'Bài 9 - Gửi phản hồi (Feedback)', const FormGuiPhanHoi()),
              menuItem(context, Icons.sell, 'Bài 10 - Danh sách sản phẩm', const MyProduct()),
              menuItem(context, Icons.newspaper, 'Bài 11 - Tin tức (API)', const NewsApp()),
              menuItem(context, Icons.lock_open, 'Bài 12 - Đăng nhập (API) & Profile', const LoginProfile()),
            ],
          ),
        ),
      );

  static Widget menuItem(BuildContext context, IconData icon, String title, Widget page) =>
      ListTile(
        leading: Icon(icon, color: Colors.blueAccent),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
      );
}
