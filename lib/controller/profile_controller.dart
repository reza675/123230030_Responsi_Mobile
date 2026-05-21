import 'dart:ui';

import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../routes/app_routes.dart';

class ProfileController extends GetxController {
  final RxString email = ''.obs;
  final RxInt favoriteCount = 0.obs;

  Box<Map>? _box;
  VoidCallback? _boxListener;

  @override
  void onInit() {
    super.onInit();
    loadEmail();
    _initFavoriteCount();
  }

  @override
  void onClose() {
    if (_boxListener != null && _box != null) {
      _box!.listenable().removeListener(_boxListener!);
    }
    super.onClose();
  }

  Future<void> loadEmail() async {
    final prefs = await SharedPreferences.getInstance();
    email.value = prefs.getString('email') ?? '';
  }

  Future<void> _initFavoriteCount() async {
    if (!Hive.isBoxOpen('favorites')) {
      await Hive.openBox<Map>('favorites');
    }
    _box = Hive.box<Map>('favorites');
    _updateFavoriteCount();
    _boxListener = () => _updateFavoriteCount();
    _box!.listenable().addListener(_boxListener!);
  }

  void _updateFavoriteCount() {
    favoriteCount.value = _box?.length ?? 0;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    await prefs.remove('email');
    Get.offAllNamed(AppRoutes.login);
  }
}
  