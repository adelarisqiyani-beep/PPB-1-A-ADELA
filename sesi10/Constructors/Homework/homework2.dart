class ApiClient {
  final String baseUrl;
  final int timeoutDetik;
  final bool useHttps;

  // 1. Concise Constructor Utama dengan named parameter dan default value
  new(this.baseUrl, {this.timeoutDetik = 30, this.useHttps = true});

  // 2. Concise Named Constructor untuk Development
  new dev(String host) 
      : baseUrl = host, 
        timeoutDetik = 5, 
        useHttps = false;

  // Method untuk mencetak status konfigurasi
  void cetakStatus() {
    print('Base URL: $baseUrl | Timeout: ${timeoutDetik}s | HTTPS: $useHttps');
  }
}

void main() {
  // Membuat konfigurasi production (memakai constructor utama)
  var clientProd = ApiClient('api.kampus.ac.id');

  // Membuat konfigurasi development (memakai named constructor dev)
  var clientDev = ApiClient.dev('localhost:8080');

  // Memanggil method cetakStatus() pada masing-masing objek
  clientProd.cetakStatus();
  clientDev.cetakStatus();
}