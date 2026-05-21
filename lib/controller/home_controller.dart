import 'package:get/get.dart';
import '../service/api_service.dart';

class HomeController extends GetxController {
  final products = <dynamic>[].obs;
  final isLoading = true.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final result = await ApiService.getProducts(page: 0);
      products.assignAll(result);
    } catch (e) {
      errorMessage.value = 'Gagal memuat data';
    } finally {
      isLoading.value = false;
    }
  }
}
