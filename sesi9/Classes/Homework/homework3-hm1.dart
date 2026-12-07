class Rekening {
  // 1. Instance Variable sesuai ketentuan
  final String nomorRekening;
  String namaPemilik;
  double saldo = 0.0;
  String? transaksiTerakhir;

  // Constructor
  Rekening(this.nomorRekening, this.namaPemilik);

  // 2. Method setor(double jumlah)
  void setor(double jumlah) {
    saldo += jumlah;
    transaksiTerakhir = 'Setor $jumlah';
  }

  // 3. Method tarik(double jumlah) dengan validasi saldo
  void tarik(double jumlah) {
    if (saldo < jumlah) {
      print('Saldo tidak cukup!');
    } else {
      saldo -= jumlah;
      transaksiTerakhir = 'Tarik $jumlah';
    }
  }

  // 4. Method cekSaldo() untuk menampilkan data sesuai format output
  void cekSaldo() {
    // Jika transaksiTerakhir null, tampilkan tanda minus "-"
    String infoTransaksi = transaksiTerakhir ?? '-';
    print('$nomorRekening | $namaPemilik | Saldo: $saldo | Terakhir: $infoTransaksi');
  }
}

void main() {

  var rek1 = Rekening('1234567', 'Chasemiller');
  var rek2 = Rekening('7654321', 'Joshuabarley');

  rek1.setor(500000.0);

  rek1.cekSaldo();
  rek2.cekSaldo();
}