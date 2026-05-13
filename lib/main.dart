import 'package:flutter/material.dart';
import 'package:flutter_application_1/services/api_service.dart'; // import ApiService
import 'pages/menu.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Đảm bảo Flutter binding sẵn sàng
  await ApiService.initToken(); // Khôi phục token đã lưu (nếu có)
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainPage(),
    );
  }
}