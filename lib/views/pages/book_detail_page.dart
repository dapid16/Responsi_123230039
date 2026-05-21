import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/book.dart';

class BookDetailPage extends StatelessWidget {
  BookDetailPage({super.key});

  // Mengambil objek data buku dari Get.arguments
  final Book book = Get.arguments as Book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(book.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover buku di tengah
            if (book.cover.isNotEmpty)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(book.cover, height: 300, fit: BoxFit.cover),
                ),
              ),
            const SizedBox(height: 20),

            // Semua data/properti buku
            _buildDetailItem("Title", book.title),
            const Divider(),
            _buildDetailItem("Original Title", book.originalTitle),
            const Divider(),
            _buildDetailItem("Release Date", book.releaseDate),
            const Divider(),
            _buildDetailItem("Pages", book.pages.toString()),
            const Divider(),
            _buildDetailItem("Description", book.description),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.blueGrey,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value.isEmpty ? '-' : value,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
