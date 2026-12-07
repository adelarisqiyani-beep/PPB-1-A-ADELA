class RekeningSyariah(final String pemilik, {required var int _saldo, final String akad = 'Wadiah'}) {
  
  this : assert(_saldo >= 100000, 'Setoran awal minimal Rp 100.000!') {
    print('Akun Syariah ($akad) atas nama $pemilik dibuka.');
  }

  void tarik(int jumlah) {
    if ((_saldo - jumlah) < 50000) {
      print('Penarikan ditolak! Saldo mengendap minimal Rp 50.000');
    } else {
      _saldo -= jumlah;
      print('$pemilik tarik Rp $jumlah. Saldo: Rp $_saldo');
    }
  }

  void info() {
    print('[$pemilik] Akad: $akad | Saldo: Rp $_saldo');
  }
}

void main() {
  var rekening = RekeningSyariah('Aisyah', saldo: 200000);
  rekening.tarik(100000);
  rekening.tarik(80000);
  rekening.info();
}