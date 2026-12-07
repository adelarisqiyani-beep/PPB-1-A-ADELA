class Transaksi {
  final String id;
  final int total;

  Transaksi(this.id, this.total);

  void info() {
    print('Transaksi [$id] - Total Belanja: Rp $total');
  }
}

mixin NotifikasiSms {
  void kirimSms(String noHp, String pesan) {
    print('SMS terkirim ke $noHp: $pesan');
  }
}

mixin class KalkulatorPajak {
  int hitungPpn(int nominal) {
    return (nominal * 11) ~/ 100; 
  }
}

class InvoiceOnline extends Transaksi with NotifikasiSms, KalkulatorPajak {
  final String namaPelanggan;

  InvoiceOnline(super.id, super.total, this.namaPelanggan);

  void prosesInvoice(String noHp) {
    info();
    int ppn = hitungPpn(total); 
    int grandTotal = total + ppn;
    print('Pelanggan: $namaPelanggan | PPN (11%): Rp $ppn | Total Akhir: Rp $grandTotal');
    kirimSms(noHp, 'Tagihan sebesar Rp $grandTotal siap dibayar.'); 
  }
}

class ModulPajakTahunan extends KalkulatorPajak {
  void buatLaporan(String divisi, int omset) {
    int pajak = hitungPpn(omset);
    print('Laporan Pajak Divisi $divisi: Rp $pajak');
  }
}

void main() {
  print('=== Skenario 1: Invoice Online ===');
  var inv = InvoiceOnline('INV-2026-001', 1000000, 'Mery kerne');
  inv.prosesInvoice('08123456789');

  print('');

  print('=== Skenario 2: Menggunakan mixin class sebagai Superclass ===');
  var laporan = ModulPajakTahunan();
  laporan.buatLaporan('Operasional IT', 50000000);

  print('');

  print('=== Skenario 3: Instansiasi Langsung mixin class ===');
  var pajakLangsung = KalkulatorPajak();
  print('Pajak nominal Rp 2.000.000 = Rp ${pajakLangsung.hitungPpn(2000000)}');
}
