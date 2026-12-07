class LayananPengiriman {
  int _beratGram = 1000;
  
  int get beratGram => _beratGram;

  set beratGram(int nilai) {
    _beratGram = nilai;
  }

  num hitungTarif() => _beratGram * 12.5;

  void prosesTujuan(Object alamat) {
    print('Memproses tujuan umum: $alamat');
  }
}

class PengirimanEkspres extends LayananPengiriman {

  @override
  set beratGram(num nilai) {
    super.beratGram = nilai.round();
  }

  @override
  int hitungTarif() => (beratGram * 15.0).toInt();

  @override
  void prosesTujuan(covariant String alamatLengkap) {
    print('Ekspres mengirim langsung ke alamat: "$alamatLengkap"');
  }
}

void main() {
  var ekspres = PengirimanEkspres();
  ekspres.beratGram = 1250.75;
  print('Berat Paket : ${ekspres.beratGram} gram');
  print('Total Tarif : Rp ${ekspres.hitungTarif()}');

  ekspres.prosesTujuan('Jl. Merdeka No. 45, Ketapang');

  print('--- Pengujian Error Covariant Runtime ---');
  try {
    LayananPengiriman layanan = ekspres;
    layanan.prosesTujuan(987654); 
  } catch (e) {
    print('Error covariant tertangkap: ${e.runtimeType} (Tipe data bukan String)');
  }
}
