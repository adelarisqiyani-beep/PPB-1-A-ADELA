class KoneksiDatabase {
  final String host;
  final String port;

  // 1. Static cache untuk menyimpan instance yang pernah dibuat
  static final Map<String, KoneksiDatabase> _cache = {};

  // 2. Private Generative Constructor (hanya bisa dipanggil dari dalam class ini)
  KoneksiDatabase._internal(this.host, this.port);

  // 3. Factory Constructor untuk mengatur logika caching
  factory KoneksiDatabase(String host, String port) {
    // Membuat key unik berdasarkan host dan port
    String key = '$host:$port';
    
    // putIfAbsent akan memasukkan ke cache jika key belum ada, 
    // atau mengembalikan objek yang sudah ada jika key tersebut sudah pernah dibuat.
    return _cache.putIfAbsent(key, () => KoneksiDatabase._internal(host, port));
  }

  // 4. Method info() untuk menampilkan status koneksi aktif
  void info() {
    print('Koneksi aktif -> $host:$port');
  }
}

void main() {
  // Membuat objek c1
  var c1 = KoneksiDatabase('localhost', '5432');
  
  // Membuat objek c2 dengan host & port yang sama persis seperti c1
  var c2 = KoneksiDatabase('localhost', '5432');
  
  // Membuat objek c3 dengan host & port yang berbeda
  var c3 = KoneksiDatabase('192.168.1.1', '3306');

  // Memanggil method info() pada c1 dan c3
  c1.info();
  c3.info();

  // Membuktikan apakah c1 dan c2 merujuk ke objek yang sama di memori
  bool isSama = identical(c1, c2);
  print('Apakah c1 dan c2 instance yang sama? $isSama');
}