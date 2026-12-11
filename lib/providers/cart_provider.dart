import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/item.dart';

/// Pengganti CartProvider (ChangeNotifier).
/// State-nya adalah `List<Item>` yang immutable: setiap perubahan
/// membuat list baru, sehingga tidak perlu notifyListeners().
class CartNotifier extends Notifier<List<Item>> {
  @override
  List<Item> build() => [];

  void addItem(Item item) {
    state = [...state, item];
  }

  void removeItem(Item item) {
    final index = state.indexOf(item);
    if (index == -1) return;
    final newList = [...state];
    newList.removeAt(index);
    state = newList;
  }

  void clearCart() {
    state = [];
  }
}

final cartProvider = NotifierProvider<CartNotifier, List<Item>>(
  CartNotifier.new,
);

/// Total harga dihitung otomatis dari isi keranjang.
final totalPriceProvider = Provider<int>((ref) {
  final items = ref.watch(cartProvider);
  return items.fold(0, (sum, item) => sum + item.price);
});
