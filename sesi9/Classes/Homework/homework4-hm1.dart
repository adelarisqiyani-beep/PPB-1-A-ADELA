class Penyimpanan {
  String lokasi = '';
  void simpan(String data) {}
  void hapus(String data) {}
}

// Class LocalStorage mengimplementasikan kontrak Penyimpanan
class LocalStorage implements Penyimpanan {
  @override
  String lokasi = 'Memori HP';

  @override
  void simpan(String data) {
    print('Menyimpan "$data" ke $lokasi');
  }

  @override
  void hapus(String data) {
    print('Menghapus "$data" dari $lokasi');
  }
}

// Class CloudStorage mengimplementasikan kontrak Penyimpanan
class CloudStorage implements Penyimpanan {
  @override
  String lokasi = 'Server Cloud';

  @override
  void simpan(String data) {
    print('Menyimpan "$data" ke $lokasi');
  }

  @override
  void hapus(String data) {
    print('Menghapus "$data" dari $lokasi');
  }
}

// Fungsi backup menerima tipe data kontrak (Penyimpanan)
void backup(Penyimpanan p, String data) {
  p.simpan(data);
}

void main() {
  backup(LocalStorage(), 'Catatan Rapat');
  backup(CloudStorage(), 'Catatan Rapat');
}