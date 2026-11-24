import 'package:kasir/models/exception.dart';

import 'models/models.dart';

void main () {
  final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 10);
  final keranjang = Keranjang()..tambah(produk, jumlah: 5);

  try {
    final transaski = keranjang.checkout();
    print('Checkout berhasil: ${transaski.idTransaksi}');
  } on StokTidakCukupException catch (e) {
    print('Gagal: ${e.pesan}');
  } on KeranjangKosongException catch (e) {
    print('Gagal: ${e.pesan}');
  } finally {
    print('Proses Checkout selesai diproses.');
  }

  print(produk.catatan??"Belum ada catatan");
}