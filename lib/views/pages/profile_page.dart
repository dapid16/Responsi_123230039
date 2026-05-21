import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final AuthController authC = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                // Foto profile = karakter pertama username
                Obx(() => CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.amber,
                  child: Text(
                    authC.username.value.isNotEmpty 
                        ? authC.username.value[0].toUpperCase() 
                        : '?',
                    style: const TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                )),
                const SizedBox(height: 20),
                
                Obx(() => Text(
                  '@${authC.username.value}',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                )),
                
                const SizedBox(height: 30),
              
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kesan & Pesan Praktikum TPM',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueGrey,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Kesan:\n'
                          'jujur kesannya diajar sama mas havas n mas alfin baik semua ngga ada yang buruk karena pembawaannya chill enjoy jadi dari kita juga ngerasa ngga ter-pressure pas belajar mobile ini. '
                          'maaf juga mas kalo pas praktikan kadang ngga merhatiin asik sendiri hehe, maaf ya mas\n\n'
                          'Pesan:\n'
                          'Semoga mas havas dan mas alfin sehat slaluu, buat mas havas semoga segera wisuda, dan mas alfin semangat buat kkn nya'
                          'pliss masss praktikum mobile dapet A yaa hehe, makasii mas.',
                          style: TextStyle(fontSize: 14, height: 1.5),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Tombol Logout
                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                    ),
                    onPressed: () => authC.logout(),
                    icon: const Icon(Icons.logout, color: Colors.white),
                    label: const Text('LOGOUT', style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}