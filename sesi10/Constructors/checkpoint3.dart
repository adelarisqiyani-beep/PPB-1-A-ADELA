class RekeningBank {
  final String _noRekening;
  final int _saldo;

  final String namaNasabah;
  final String tipeAkun;

  bool isActive = true;

  RekeningBank({
    required String noRekening,
    required this.namaNasabah,
    int saldoAwal = 0,
  })  : assert(noRekening.length == 10, 'No rekening wajib 10 digit!'),
        assert(saldoAwal >= 0, 'Saldo awal tidak boleh negatif!'),
        _noRekening = noRekening,
        _saldo = saldoAwal,
        tipeAkun = (saldoAwal >= 10000000) ? 'Prioritas' : 'Reguler';


  void tampilkanInfo() {
    print('[$_noRekening] $namaNasabah | Saldo: Rp $_saldo | Tipe: $tipeAkun | Aktif: $isActive');
  }
}


void main() {
  var nasabah1 = RekeningBank(
    noRekening: '1234567890',
    namaNasabah: 'Mery',
    saldoAwal: 2500000,
  );

  var nasabah2 = RekeningBank(
    noRekening: '9876543210',
    namaNasabah: 'Margareta',
    saldoAwal: 15000000,
  );

  var nasabah3 = RekeningBank(
    noRekening: '1890765437',
    namaNasabah: 'Chasemiller',
    saldoAwal: 150000,
  );


  nasabah1.tampilkanInfo();
  nasabah2.tampilkanInfo();
  nasabah3.tampilkanInfo();
}
