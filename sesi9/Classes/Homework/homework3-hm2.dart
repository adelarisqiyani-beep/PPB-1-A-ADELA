class SesiLogin {
  // Instance variable sesuai ketentuan
  final String userId;
  late String token;
  bool isOnline = false;
  String? waktuLogout;

  // Constructor
  SesiLogin(this.userId);

  // Method login() mengisi token dan mengubah isOnline menjadi true
  void login() {
    token = 'TKN-$userId';
    isOnline = true;
  }

  // Method logout(String waktu) mengubah isOnline menjadi false dan mengisi waktuLogout
  void logout(String waktu) {
    isOnline = false;
    waktuLogout = waktu;
  }

  // Method status() menampilkan semua data
  void status() {
    // Jika token belum diisi (walaupun jarang dipanggil sebelum login), kita beri penanganan aman
    String infoToken = isOnline ? token : 'Belum login / Tidak aktif';
    String infoLogout = waktuLogout ?? '-';
    
    print('UserId: $userId | Token: $infoToken | Online: $isOnline | Logout: $infoLogout');
  }
}

void main() {
 var sesi1 = SesiLogin('USR001');
  sesi1.login();
  sesi1.status();
  sesi1.logout('10:30 WIB');
  sesi1.status();

print('-----------------------------------------------');

  var sesi2 = SesiLogin('USR002');
  sesi2.login();
  sesi2.status();
}