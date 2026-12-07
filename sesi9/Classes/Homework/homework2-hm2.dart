class Invoice {
  // Property
  String nomor;
  String namaKlien;
  double subtotal;
  double pajak;
  double diskon;

  // Constructor utama dengan named parameter + default value
  Invoice({
    required this.nomor,
    required this.namaKlien,
    required this.subtotal,
    this.pajak = 11,
    this.diskon = 0,
  });

  // Named constructor khusus untuk member (diskon otomatis 10)
  Invoice.member({
    required this.nomor,
    required this.namaKlien,
    required this.subtotal,
    this.pajak = 11,
    this.diskon = 10,
  });

  // Method hitungTotal()
  // Petunjuk: hitung diskon lebih dulu, lalu pajak dari harga setelah diskon
  double hitungTotal() {
    double nilaiDiskon = subtotal * (diskon / 100);
    double setelahDiskon = subtotal - nilaiDiskon;
    double nilaiPajak = setelahDiskon * (pajak / 100);
    return setelahDiskon + nilaiPajak;
  }

  // Method cetak() disesuaikan formatnya dengan gambar
  void cetak() {
    print('Nomor Invoice : $nomor');
    print('Nama Klien    : $namaKlien');
    print('Subtotal      : Rp $subtotal');
    print('Diskon        : $diskon%');
    print('Pajak         : $pajak%');
    print('Total Bayar   : Rp ${hitungTotal()}');
    print('-----------------------------------');
  }
}

void main() {
  
  var invbiasa = Invoice(
    nomor: 'INV/2026/001',
    namaKlien: 'Andi',
    subtotal: 1000000.0,
  );

  var invmember = Invoice.member(
    nomor: 'INV/2026/002',
    namaKlien: 'Siti',
    subtotal: 1000000.0,
  );

  invbiasa.cetak();
  invmember.cetak();

  double totalBiasa = invbiasa.hitungTotal();
  double totalMember = invmember.hitungTotal();

  print('Perbandingan Total:');
  print('Total Invoice Biasa : Rp $totalBiasa');
  print('Total Invoice Member: Rp $totalMember');
  print('Hasil: Invoice member lebih murah karena mendapat potongan diskon 10%.');
}