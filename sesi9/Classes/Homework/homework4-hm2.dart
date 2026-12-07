class ApiCuaca {
  double ambilSuhu(String kota) {
    print('Menghubungi server cuaca...');
    return 0;
  }
}

// 1. Membuat MockApiCuaca implements ApiCuaca
class MockApiCuaca implements ApiCuaca {
  @override
  double ambilSuhu(String kota) {
    // Mengembalikan data tetap sesuai ketentuan
    if (kota.toLowerCase() == 'surabaya') {
      return 33.5;
    } else if (kota.toLowerCase() == 'malang') {
      return 24.0;
    } else {
      return 28.0; // Kota lain
    }
  }
}

// 2. Fungsi untuk menampilkan cuaca
void tampilkanCuaca(ApiCuaca api, String kota) {
  double suhu = api.ambilSuhu(kota);
  print('Suhu di $kota: $suhu °C');
}

void main() {
  var mockApi = MockApiCuaca();

  tampilkanCuaca(mockApi, 'Surabaya');
  tampilkanCuaca(mockApi, 'Malang');
  tampilkanCuaca(mockApi, 'Jakarta'); 
}