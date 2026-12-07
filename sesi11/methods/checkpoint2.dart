class Uang {
  final int nominal;
  Uang(this.nominal);

  Uang operator +(Uang lain) => Uang(nominal + lain.nominal);

  Uang operator -(Uang lain) {
    if (nominal < lain.nominal) {
      print('Peringatan: Saldo menjadi minus!');
    }
    return Uang(nominal - lain.nominal);
  }

  Uang operator *(int kelipatan) => Uang(nominal * kelipatan);

  bool operator >(Uang lain) => nominal > lain.nominal;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Uang && runtimeType == other.runtimeType && nominal == other.nominal);

  @override
  int get hashCode => nominal.hashCode;

  @override
  String toString() => 'Rp $nominal';
}


void main() {
  var alpukat = Uang(50000);
  var bengkoang = Uang(20000);


  print('alpukat = $alpukat');
  print('bengkoang = $bengkoang');
  print('alpukat + bengkoang = ${alpukat + bengkoang}');
  print('alpukat - bengkoang = ${alpukat - bengkoang}');
  print('bengkoang * 3 = ${bengkoang * 3}');
  print('Apakah alpukat > bengkoang? ${alpukat > bengkoang}');
  print('Apakah alpukat == Uang(50000)? ${alpukat == Uang(50000)}');
  print('Apakah alpukat != bengkoang? ${alpukat != bengkoang}');
}
