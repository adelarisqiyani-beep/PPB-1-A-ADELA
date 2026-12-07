class KomponenUI {
  final String id;
  KomponenUI(this.id);

  void render() => print('[$id] Merender komponen ke layar ponsel.');
}

mixin AnimasiFadeIn on KomponenUI {
  void tampilkanDenganAnimasi() {
    super.render(); 
    print('[$id] Menjalankan efek animasi fade-in transisi 300ms.');
  }
}

mixin BisaDiklik {
  void onKlik();

  void tanganiSentuhan() {
    print('Sentuhan layar terdeteksi!');
    onKlik();
  }
}

class TombolKirim extends KomponenUI with BisaDiklik, AnimasiFadeIn {
  final String label;

  TombolKirim(super.id, this.label);

  @override
  void onKlik() {
    print('[$label] Aksi dijalankan: Formulir pendaftaran berhasil dikirim!');
  }
}

void main() {
  var btn = TombolKirim('btn-kirim-tata', 'KIRIM KRS');
  btn.tampilkanDenganAnimasi();
  btn.tanganiSentuhan();

  var panel = KomponenUI('panel-tata');
}
