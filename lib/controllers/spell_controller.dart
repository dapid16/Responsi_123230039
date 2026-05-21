import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../models/spell.dart';
import '../services/spell_service.dart';

class SpellController extends GetxController {
  final SpellService _service = SpellService();
  
  late Box<Spell> _favBox;

  final RxList<Spell> spells = <Spell>[].obs;
  final RxList<Spell> favoriteSpells = <Spell>[].obs;
  final RxBool isLoading = false.obs;

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  @override
  void onInit() {
    getSpells();
    _loadFavoriteBox();
    super.onInit();
  }

  void _loadFavoriteBox() async {
    const boxName = 'favorite_spells';
    if (!Hive.isBoxOpen(boxName)) {
      _favBox = await Hive.openBox<Spell>(boxName);
    } else {
      _favBox = Hive.box<Spell>(boxName);
    }
    
    loadFavorites();
  }

  void getSpells() async {
    try {
      isLoading.value = true;
      final data = await _service.fetchSpells();
      spells.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // Tarik data favorit dari Hive local storage
  void loadFavorites() {
    favoriteSpells.assignAll(_favBox.values.toList());
  }


  bool isFavorite(Spell spell) {
    return favoriteSpells.any((s) => s.spell == spell.spell);
  }

  // Logika toggle (Tambah/Hapus Favorit) -> Pakai Snackbar untuk Halaman Spells
  void toggleFavorite(Spell spell) {
    if (isFavorite(spell)) {
      // Hapus dari Hive jika sudah favorit
      final keyToRemove = _favBox.keys.firstWhere((k) {
       final item = _favBox.get(k);
       return item?.spell == spell.spell;
      });
      _favBox.delete(keyToRemove);
      favoriteSpells.removeWhere((s) => s.spell == spell.spell);
      
      Get.snackbar(
        "Dihapus", 
        "${spell.spell} dihapus dari favorit", 
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(10), 
        duration: const Duration(seconds: 1)
        
      );
    } else {
      _favBox.add(spell);
      favoriteSpells.add(spell);
      
      Get.snackbar(
        "Ditambahkan", 
        "${spell.spell} ditambahkan ke favorit", 
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        margin: const EdgeInsets.all(10), 
        duration: const Duration(seconds: 1)
      );
    }
  }

  void removeFromFavoritePage(Spell spell) {
    final keyToRemove = _favBox.keys.firstWhere((k) {
      final item = _favBox.get(k);
      return item?.spell == spell.spell;
    });
    _favBox.delete(keyToRemove);
    favoriteSpells.removeWhere((s) => s.spell == spell.spell);
  }
}