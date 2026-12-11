import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:state_management_demo/main.dart';

// Tambah barang lalu tunggu SnackBar hilang supaya tidak menutupi tombol
Future<void> tambahBarang(WidgetTester tester, int index) async {
  await tester.tap(find.byIcon(Icons.add).at(index));
  await tester.pumpAndSettle();
  await tester.pump(const Duration(seconds: 5));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('tambah barang, hapus item, lalu checkout', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    expect(find.text('Katalog Barang'), findsOneWidget);
    expect(find.text('Rp 10.000.000'), findsOneWidget);

    // Tambah Laptop dan Mouse -> badge menampilkan 2
    await tambahBarang(tester, 0);
    await tambahBarang(tester, 1);
    expect(find.text('2'), findsOneWidget);

    // Buka keranjang
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();
    expect(find.text('Keranjang Saya'), findsOneWidget);
    expect(find.text('Total: Rp 10.200.000'), findsOneWidget);

    // Hapus item pertama (Laptop)
    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pump();
    expect(find.text('Total: Rp 200.000'), findsOneWidget);

    // Checkout -> keranjang kosong
    await tester.tap(find.text('Checkout'));
    await tester.pump();
    expect(find.text('Keranjang kosong'), findsOneWidget);
  });
}
