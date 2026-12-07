class RekeningBank {
  final String nomor;
  int saldo;

  RekeningBank(this.nomor, this.saldo);

  void setor(int jumlah) {
    saldo += jumlah;
  }

  bool tarik(int jumlah) {
    if (saldo >= jumlah) {
      saldo -= jumlah;
      return true;
    } else {
      return false;
    }
  }
}

class TabunganBerbunga extends RekeningBank {
  final int biayaAdmin = 2500;

  TabunganBerbunga(super.nomor, super.saldo);

  void tambahBunga(double persen) {
    int bunga = (saldo * persen) ~/ 100;
    setor(bunga);
    print('Bunga $persen% (Rp $bunga) ditambahkan. Saldo: Rp $saldo');
  }

  @override
  bool tarik(int jumlah) {
    int total = jumlah + biayaAdmin;
    bool berhasil = super.tarik(total);
    if (berhasil) {
      print('Tarik Rp $jumlah + Admin Rp $biayaAdmin berhasil. Sisa saldo: Rp $saldo');
    } else {
      print('Saldo tidak mencukupi untuk penarikan Rp $jumlah dan admin Rp $biayaAdmin.');
    }
    return berhasil;
  }
}

void main() {
  var tabungan = TabunganBerbunga('1234567890', 500000);
  
  tabungan.tambahBunga(5);
  tabungan.tarik(100000);
}