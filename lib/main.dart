import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'models/spell.dart';

void main() async {
  // Wajib dipanggil sebelum inisialisasi hal lain di fungsi main()
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inisialisasi Hive untuk local storage
  await Hive.initFlutter();

  Hive.registerAdapter(SpellAdapter());

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Harry Potter App',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.login, // Aplikasi mulai dari halaman Login
      getPages: AppPages.pages,
    );
  }
}