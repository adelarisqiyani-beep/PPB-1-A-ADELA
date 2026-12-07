class Notifikasi {
  String pengirim = 'System';
  void kirim(String tujuan, String pesan) {}
}

class EmailNotif implements Notifikasi {
  @override
  String pengirim = 'Mery@miller.com';

  @override
  void kirim(String tujuan, String pesan) {
    print('[EMAIL] $pengirim → $tujuan: $pesan');
  }
}

class WhatsAppNotif implements Notifikasi {
  @override
  String pengirim = 'Joshua Barley Official';

  @override
  void kirim(String tujuan, String pesan) {
    print('[WHATSAPP] $pengirim → $tujuan: $pesan');
  }
}

void kirimOtp(Notifikasi layanan, String tujuan) {
  layanan.kirim(tujuan, 'Kode OTP Anda: 2026');
}

void main() {
  kirimOtp(EmailNotif(), 'Chasemiller@mail.com');
  kirimOtp(WhatsAppNotif(), '0851-8080-2256');
}