mixin Diskon {
  int get harga;
  int get persenDiskon;
  int hargaAkhir() => harga - (harga * persenDiskon ~/ 100);
}

class Buku with Diskon {
  @override
  final int harga;

  @override
  final int persenDiskon = 10;

  Buku(this.harga);
}

class Seminar with Diskon {
  @override
  final int harga;
  final bool mahasiswa;

  Seminar(this.harga, this.mahasiswa);

  @override
  int get persenDiskon => mahasiswa ? 50 : 0;
}

void main() {
  print(Buku(80000).hargaAkhir());
  print(Seminar(100000, true).hargaAkhir());
  print(Seminar(100000, false).hargaAkhir());
}