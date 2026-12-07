class Mahasiswa(final String nim, var String nama) {
  
  String get sapaan => 'Halo, Mahasiswa $nama (NIM: $nim)';
}

void cetakInfo(String teks) => print(teks);

void main() {
  var mhs = Mahasiswa('304025002', 'Mery');
  cetakInfo(mhs.sapaan);
}