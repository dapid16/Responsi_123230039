import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/book_controller.dart';
import '../../controllers/auth_controller.dart';
import '../../routes/app_routes.dart';

class BooksPage extends StatelessWidget {
  BooksPage({super.key});

  final BookController controller = Get.put(BookController());
  final AuthController authC = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Books'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person, color: Colors.blueGrey),
            onPressed: () => Get.toNamed(AppRoutes.profile),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authC.logout(),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.books.length,
          itemBuilder: (context, index) {
            final book = controller.books[index];
            
            return InkWell(
              onTap: () {
                Get.toNamed(AppRoutes.bookDetail, arguments: book);
              },
              child: Card(
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Cover buku
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: book.cover.isNotEmpty
                            ? Image.network(
                                book.cover,
                                width: 80,
                                height: 120,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                width: 80,
                                height: 120,
                                color: Colors.grey[300],
                                child: const Icon(Icons.book, size: 40),
                              ),
                      ),
                      const SizedBox(width: 16),
                      // Judul dan Tanggal Rilis
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Release Date: ${book.releaseDate}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blueGrey,
        onPressed: () => Get.toNamed(AppRoutes.spells),
        label: const Text("Lihat Spells", style: TextStyle(color: Colors.white)),
        icon: const Icon(Icons.bolt, color: Colors.amber),
      ),
    );
  }
}
