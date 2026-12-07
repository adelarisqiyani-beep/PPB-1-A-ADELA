mixin NotifWhatsapp {
  void kirimWa(String noHp, String pesan) =>
      print('[Whatsapp ke $noHp]: $pesan');
}

mixin NotifEmail {
  void kirimEmail(String email, String pesan) =>
      print('[Email ke $email]: $pesan');
}

class LayananNotifikasi with NotifWhatsapp, NotifEmail {
  final String pengirim;

  LayananNotifikasi(this.pengirim);
}

void main() {
  var notif = LayananNotifikasi('Server POLITAP');

  notif.kirimWa('081234567890', 'Kode OTP: 9821');
  notif.kirimEmail('mhs@politap.ac.id', 'Jadwal Kuliah Diperbarui');
}