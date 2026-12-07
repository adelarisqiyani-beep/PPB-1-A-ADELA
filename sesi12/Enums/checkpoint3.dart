enum StatusPesanan {
  menungguPembayaran('Menunggu Pembayaran'),
  diproses('Sedang Dimasak'),
  diantar('Dalam Pengantaran'),
  selesai('Pesanan Diterima'),
  dibatalkan('Pesanan Dibatalkan');

  final String label;
  const StatusPesanan(this.label);

  StatusPesanan? get tahapBerikutnya => switch (this) {
    StatusPesanan.menungguPembayaran => StatusPesanan.diproses,
    StatusPesanan.diproses => StatusPesanan.diantar,
    StatusPesanan.diantar => StatusPesanan.selesai,
    StatusPesanan.selesai => null, // Titik akhir alur sukses
    StatusPesanan.dibatalkan => null, // Titik akhir alur pembatalan
  };


  // Helper getter untuk mengecek apakah alur sudah mencapai tahap final
  bool get isFinal => this == selesai || this == dibatalkan;
}


// 2. Class Pengelolaan Pesanan
class PesananMakanan {
  final String kodePesanan;
  final String namaPemesan;
  StatusPesanan status = StatusPesanan.menungguPembayaran;


  PesananMakanan(this.kodePesanan, this.namaPemesan);


  void prosesTahapBerikutnya() {
    final next = status.tahapBerikutnya;
    if (next != null) {
      status = next;
      print('Pesanan $kodePesanan ($namaPemesan): Status diperbarui -> ${status.label}');
    } else {
      print('Pesanan $kodePesanan ($namaPemesan): Alur sudah berakhir (${status.label})');
    }
  }


  void info() {
    print('[$kodePesanan] Pemesan: $namaPemesan | Status: ${status.label} (Index: ${status.index}, Final: ${status.isFinal})');
  }
}

void main() {
  var pesanan = PesananMakanan('ORD-8821', 'Mery');
  pesanan.info();

  print('');
  print('Simulasi pembaruan status pesanan bebek tata:');
  pesanan.prosesTahapBerikutnya(); 
  pesanan.prosesTahapBerikutnya(); 
  pesanan.prosesTahapBerikutnya(); 
  pesanan.prosesTahapBerikutnya();

  print('');
  pesanan.info();
}
