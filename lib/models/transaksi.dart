import 'item_transaksi.dart';
import 'produk.dart';
import 'bisa_dicetak.dart';

class Transaksi implements BisaDicetak {
  final String idTransaksi;
  final List<ItemTransaksi> _item = [];

  Transaksi(this.idTransaksi);

  void tambahItem(Produk produk, int jumlah) {
    _item.add(ItemTransaksi(produk, jumlah));
  }

  List<ItemTransaksi> get items => List.unmodifiable(_item);

  double get totalHarga => _item.fold(0.0, (sum, item) => sum + item.subtotal);

  @override
  String cetakStruk() {
    final buffer = StringBuffer()..writeln('==== STRUK: $idTransaksi ===');
    for (final item in _item) {
      buffer.writeln('${item.produk.nama} x${item.jumlah} = Rp${item.subtotal.toStringAsFixed(0)}');
    }
    buffer.writeln('TOTAL: Rp${totalHarga.toStringAsFixed(0)}');
    return buffer.toString();
  }
}