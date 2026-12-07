class ItemBelanja {
  final String nama;
  final int harga;
  int kuantitas;

  ItemBelanja(this.nama, this.harga, this.kuantitas);

  int hitungSubtotal() {
    return harga * kuantitas;
  }

  void tambahKuantitas(int n) {
    kuantitas += n;
  }

  void kurangiKuantitas(int n) {
    if (kuantitas >= n) {
      kuantitas -= n;
    } else {
      print('Kuantitas $nama tidak mencukupi untuk dikurangi!');
    }
  }

  void info() {
    print('$nama x$kuantitas @ Rp $harga = Rp ${hitungSubtotal()
    }');
  }
}

void main() {
  var item1 = ItemBelanja('Kopi', 15000, 2);
  var item2 = ItemBelanja('Roti', 10000, 3);

  item1.info();
  item2.info();

  int totalBelanja = item1.hitungSubtotal() + item2.hitungSubtotal();
  print('Total Belanja: Rp $totalBelanja');
}