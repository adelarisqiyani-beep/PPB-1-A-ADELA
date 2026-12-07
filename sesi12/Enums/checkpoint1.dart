enum StatusKrs {
  draf,
  diajukan,
  disetujui,
  ditolak,
}

class RencanaStudi {
  final String nim;
  final int totalSks;
  StatusKrs status = StatusKrs.draf; 

  RencanaStudi(this.nim, this.totalSks);

  void ajukan() {
    if (status == StatusKrs.draf) {
      status = StatusKrs.diajukan;
      print('KRS NIM $nim berhasil diajukan ke Dosen Wali.');
    }
  }

  void setujui() {
    if (status == StatusKrs.diajukan) {
      status = StatusKrs.disetujui;
      print('KRS NIM $nim telah disetujui.');
    }
  }

  void tolak(String alasan) {
    if (status == StatusKrs.diajukan) {
      status = StatusKrs.ditolak;
      print('KRS NIM $nim ditolak! Alasan: $alasan');
    }
  }

  void info() {
    print('[$nim] Total SKS: $totalSks | Status: ${status.name.toUpperCase()}');
  }
}


void main() {
  var krs1 = RencanaStudi('342025002', 19);
  krs1.info();

  krs1.ajukan();

  krs1.setujui();

  krs1.info();
}
