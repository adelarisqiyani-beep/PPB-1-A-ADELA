enum GolonganUkt {
  golongan1(500000,  'mending ke jepang', true),
  golongan2(1500000, 'Rumah subsidi diambil', true),
  golongan3(2500000, 'Mbg sangat enak', false),
  golongan4(4000000, 'Pajak sangat bagus', false);

  final int nominal;
  final String keterangan;
  final bool bersubsidi;

  const GolonganUkt(this.nominal, this.keterangan, this.bersubsidi);

  int cicilan(int kali) => nominal ~/ kali;

  void tampilkan() {
    String sub = bersubsidi ? ' [Subsidi Pemerintah]' : '';
    print('${name.toUpperCase()}: Rp $nominal ($keterangan)$sub');
  }
}

void main() {
  for (var ukt in GolonganUkt.values) {
    ukt.tampilkan();
  }

  print('Cicilan Golongan 3 (4x): Rp ${GolonganUkt.golongan3.cicilan(4)}/bulan');
}
