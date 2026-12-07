class AkunFintech {
  final String _nik; // Private field
  final String namaLengkap;
  final int _pin; // Private field
  final String statusVerifikasi;

  AkunFintech({
    required String nik,
    required this.namaLengkap,
    required int pin,
    int saldoAwal = 0,
  })  : assert(nik.length == 16, 'NIK harus 16 digit!'),
        assert(pin >= 100000 && pin <= 999999, 'PIN harus 6 digit!'),
        _nik = nik,
        _pin = pin,
        statusVerifikasi = (saldoAwal > 0) ? 'Terverifikasi' : 'Pending';

  void infoAkun() {
    String nikmasked = '${_nik.substring(0, 6)}******';
    print('NIK: $nikmasked | $namaLengkap | Status: $statusVerifikasi');
  }
}

void main() {
  var akun1 = AkunFintech(
    nik: '1234567890123456',
    namaLengkap: 'Tata Vintage',
    pin: 123456,
    saldoAwal: 100000,
  );

  // 2. Membuat 1 akun tanpa saldo awal / 0 (Status: Pending)
  var akun2 = AkunFintech(
    nik: '6543210987654321',
    namaLengkap: 'Chase pwincess',
    pin: 654321,
    saldoAwal: 0,
  );

  // Memanggil method infoAkun() pada masing-masing objek
  akun1.infoAkun();
  akun2.infoAkun();
}