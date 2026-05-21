import 'package:get/get.dart';
import '../views/pages/login_page.dart';
import '../views/pages/books_page.dart';
import '../views/pages/book_detail_page.dart';
import '../views/pages/spell_page.dart';
import '../views/pages/favorite_spell_page.dart';
import '../views/pages/profile_page.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => LoginPage(),
    ),
    GetPage(
      name: AppRoutes.books,
      page: () => BooksPage(),
    ),
    GetPage(
      name: AppRoutes.bookDetail,
      page: () => BookDetailPage(),
    ),
    GetPage(
      name: AppRoutes.spells,
      page: () => SpellPage(),
    ),
    GetPage(
      name: AppRoutes.favoriteSpells,
      page: () => FavoriteSpellPage(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => ProfilePage(),
    ),
  ];
}