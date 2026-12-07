class Antrean {
  // Static variable
  static const String loket = 'CS';
  static int nomorTerakhir = 0;
  static int kuotaHarian = 5;

  // Instance variable
  String namaPengunjung;
  late String nomorAntrean;

  // Constructor
  Antrean(this.namaPengunjung) {
    if (kuotaHarian > 0) {
      nomorTerakhir++;
      kuotaHarian--;
      
      // Format nomor antrean (contoh: CS-001)
      String nomorFormat = nomorTerakhir.toString().padLeft(3, '0');
      nomorAntrean = '$loket-$nomorFormat';
    } else {
      print('Kuota hari ini sudah penuh!');
      nomorAntrean = '-';
    }
  }

  // Method untuk mencetak info pengunjung
  void cetakInfo() {
    print('$namaPengunjung mendapat nomor: $nomorAntrean');
  }
}


void main() {
  var p1 = Antrean('Mery');
  var p2 = Antrean('Margareta');
  var p3 = Antrean('Ajeng');
  var p4 = Antrean('Aulia');
  var p5 = Antrean('Nayra');
  var p6 = Antrean('Adela');     
  var p7 = Antrean('Tong Tong'); 

  print('\n--- Informasi Beberapa Pengunjung ---');
  p1.cetakInfo();
  p2.cetakInfo();
  p3.cetakInfo();
  p4.cetakInfo();
  p5.cetakInfo();
  p6.cetakInfo();
  p7.cetakInfo();
  
  print('Sisa kuota hari ini: ${Antrean.kuotaHarian}');
}