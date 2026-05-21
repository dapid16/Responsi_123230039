import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/spell_controller.dart';
import '../../controllers/auth_controller.dart';
import '../../routes/app_routes.dart';

class SpellPage extends StatelessWidget {
  SpellPage({super.key});

  final SpellController controller = Get.put(SpellController());
  final AuthController authC = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Spells Gallery'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.redAccent),
            tooltip: 'Favorite Spells',
            onPressed: () => Get.toNamed(AppRoutes.favoriteSpells),
          ),
          IconButton(
            icon: const Icon(Icons.book, color: Colors.blueGrey),
            tooltip: 'Books',
            onPressed: () => Get.toNamed(AppRoutes.books),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () => authC.logout(),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: controller.spells.length,
          itemBuilder: (context, index) {
            final spell = controller.spells[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                title: Text(spell.spell, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(spell.use),
                trailing: Obx(() {
                  final isFav = controller.isFavorite(spell);
                  return IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.grey,
                    ),
                    onPressed: () => controller.toggleFavorite(spell), 
                  );
                }),
              ),
            );
          },
        );
      }),
    );
  }
}