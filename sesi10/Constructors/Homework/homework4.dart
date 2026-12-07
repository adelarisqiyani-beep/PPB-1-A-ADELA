// 1. Superclass Orang
class Orang {
  final String nama;
  final int umur;

  Orang(this.nama, this.umur);

  // Named constructor map untuk mengisi field dari Map
  Orang.dariMap(Map<String, dynamic> data)
      : nama = data['nama'] as String,
        umur = data['umur'] as int;
}

// 2. Subclass Mahasiswa extends Orang
class Mahasiswa extends Orang {
  final String nim;

  // Generative constructor utama menggunakan super parameters
  Mahasiswa(super.nama, super.umur, this.nim);

  // Named constructor map menggunakan super.dariMap()
  Mahasiswa.dariMap(Map<String, dynamic> data)
      : nim = data['nim'] as String,
        super.dariMap(data);

  // Factory constructor dari teks CSV (format: 'nama,umur,nim')
  factory Mahasiswa.dariCsv(String csv) {
    var bagian = csv.split(',');
    String nama = bagian[0].trim();
    int umur = int.parse(bagian[1].trim());
    String nim = bagian[2].trim();
    return Mahasiswa(nama, umur, nim);
  }

  // Method tampilkan() sesuai format contoh output
  void tampilkan() {
    print('→ Mahasiswa: $nama ($umur thn) - NIM: $nim');
  }
}

void main() {
  // 1. Membuat 1 mahasiswa dari data Map
  var dataMap = {'nama': 'Meyi', 'umur': 19, 'nim': '3042025002',};
  var mahasiswa1 = Mahasiswa.dariMap(dataMap);

  var dataCvs = ('Tata Kerne, 19, 3042025006');
  var mahasiswa2 = Mahasiswa.dariCsv(dataCvs);

  mahasiswa1.tampilkan();
  mahasiswa2.tampilkan();
}