import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {

  final RxString username = ''.obs;

  // Method yang dipanggil saat controller ini pertama kali diinisialisasi
  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  // Cek apakah user sudah login sebelumnya
  void checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    
    if (isLoggedIn) {
      username.value = prefs.getString('username') ?? 'User';
      // Kalau sudah login, langsung skip ke halaman Books
      Get.offAllNamed(AppRoutes.books);
    }
  }

  // Fungsi Login
  void login(String inputUsername, String password) async {
    if (inputUsername.length < 5) {
      Get.snackbar(
        'Error', 
        'Username minimal 5 karakter!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(10),
      );
      return;
    }

    if (password == '123230039') {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true); 
      await prefs.setString('username', inputUsername); 
      username.value = inputUsername; 
      
      Get.snackbar(
        'Berhasil', 
        'Login sukses, selamat datang $inputUsername!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        margin: const EdgeInsets.all(10),
      );
      
      // Pindah ke halaman Books dan hapus history route sebelumnya
      Get.offAllNamed(AppRoutes.books);
    } else {
      Get.snackbar(
        'Gagal', 
        'Password salah!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(10),
      );
    }
  }

  // Fungsi Logout
  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn'); 
    await prefs.remove('username'); 
    username.value = '';
    
    Get.snackbar(
      'Logout', 
      'Berhasil keluar dari aplikasi',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.orange,
      colorText: Colors.white,
      margin: const EdgeInsets.all(10),
    );
    
    Get.offAllNamed(AppRoutes.login);
  }
}