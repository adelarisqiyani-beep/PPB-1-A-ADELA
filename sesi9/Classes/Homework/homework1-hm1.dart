class Produk {
  // 1. Property
  String kode;
  String nama;
  double harga;
  int stok;

  // Constructor untuk menginisialisasi data
  Produk(this.kode, this.nama, this.harga, this.stok);

  // 2. Method tambahStok
  void tambahStok(int jumlah) {
    stok += jumlah;
    print('Stok ditambah $jumlah, stok sekarang: $stok');
  }

  // 3. Method kurangiStok dengan validasi
  void kurangiStok(int jumlah) {
    if (stok < jumlah) {
      print('Stok tidak mencukupi!');
    } else {
      stok -= jumlah;
      print('Stok dikurangi $jumlah, stok sekarang: $stok');
    }
  }

  // 4. Method tampilkanInfo sesuai format output
  void tampilkanInfo() {
    print('[$kode] $nama - Rp $harga | Stok: $stok');
  }
}

void main() {
  var p1 = Produk('P001', 'Laptop Asus', 9500000, 5);
  var p2 = Produk('P002', 'Mouse Wireless', 250000, 10);

  p1.tampilkanInfo();        
  p1.tambahStok(3);          
  p1.kurangiStok(10);        

  print('---');

  p2.tampilkanInfo();
  p2.kurangiStok(12);         
}