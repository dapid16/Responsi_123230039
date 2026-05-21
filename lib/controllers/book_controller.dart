import 'package:get/get.dart';
import '../models/book.dart';
import '../services/book_service.dart';

class BookController extends GetxController {
  final BookService _service = BookService();

  final RxList<Book> books = <Book>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    getBooks();
    super.onInit();
  }

  void getBooks() async {
    try {
      isLoading.value = true;
      final data = await _service.fetchBooks();
      books.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
