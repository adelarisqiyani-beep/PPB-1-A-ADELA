class Karyawan {
  static const String perusahaan = 'PT Tarot Nebulax';
  static int jumlahKaryawan = 0;

  late final String id;
  String nama;

  Karyawan(this.nama) {
    jumlahKaryawan++;
    id = 'EMP-$jumlahKaryawan';
  }

  void info() => print('$id | $nama | ${Karyawan.perusahaan}');
}

void main() {
  var k1 = Karyawan('Mery');
  var k2 = Karyawan('Margareta');
  var k3 = Karyawan('Galuh');


  k1.info();
  k2.info();
  k3.info();
  print('Total karyawan: ${Karyawan.jumlahKaryawan}');
}
