class KalkulatorGaji {
  // Static variable
  static const double persenPajak = 5;

  // Static method: menghitung nilai pajak
  static double hitungPajak(double gajiKotor) {
    return gajiKotor * (persenPajak / 100);
  }

  // Static method: menghitung gaji bersih ((gaji pokok + tunjangan) - pajak)
  static double gajiBersih(double gajiPokok, double tunjangan) {
    double gajiKotor = gajiPokok + tunjangan;
    double pajak = hitungPajak(gajiKotor);
    return gajiKotor - pajak;
  }

  // Static method: mencetak slip gaji lengkap sesuai format output
  static void slip(String nama, double gajiPokok, double tunjangan) {
    double gajiKotor = gajiPokok + tunjangan;
    double pajak = hitungPajak(gajiKotor);
    double bersih = gajiBersih(gajiPokok, tunjangan);

    print('=== SLIP GAJI: $nama ===');
    print('Gaji Pokok: $gajiPokok');
    print('Tunjangan: $tunjangan');
    print('Pajak (5%): $pajak');
    print('Gaji Bersih: $bersih\n');
  }
}

void main() {
  KalkulatorGaji.slip('Mery', 8000000.0, 1000000.0);
  KalkulatorGaji.slip('Margareta', 7500000.0, 750000.0);
  KalkulatorGaji.slip('Ajeng', 9000000.0, 1200000.0);
}