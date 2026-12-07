class Pahlawan {
  final String nama;
  int level;

  Pahlawan(this.nama, this.level);
}

mixin KemampuanTerbang {
  void terbang() => print('  → Meluncur dan bermanuver di udara!');
}

mixin SihirElemen {
  void lemparMantra(String elemen) => print('  → Mengeluarkan badai sihir berelemen $elemen!');
}

mixin PertahananBaja {
  void tangkisSerangan(int damage) => print('  → Menangkis serangan sebesar $damage damage dengan perisai baja!');
}

class KsatriaLangit extends Pahlawan with KemampuanTerbang, PertahananBaja {
  KsatriaLangit(super.nama, super.level);

  void status() => print('[$nama - Ksatria Langit (Lvl $level)]');
}

class PenyihirAngin extends Pahlawan with KemampuanTerbang, SihirElemen {
  PenyihirAngin(super.nama, super.level);

  void status() => print('[$nama - Penyihir Angin (Lvl $level)]');
}

void main() {
  var ksatria = KsatriaLangit('Mery Josjis', 25);
  ksatria.status();
  ksatria.terbang();
  ksatria.tangkisSerangan(120);

  print('---');

  var penyihir = PenyihirAngin('Tata Kerneoii', 30);
  penyihir.status();
  penyihir.terbang();
  penyihir.lemparMantra('Tornado');
}
