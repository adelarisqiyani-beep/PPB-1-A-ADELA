class Durasi.dariMenit(final int totalMenit) {
  
  int get jam => totalMenit ~/ 60;
  int get sisaMenit => totalMenit % 60;

  void info() {
    print('Durasi tayang: $totalMenit menit ($jam jam $sisaMenit menit)');
  }
}

class const ResolusiLayar(final int lebar, final int tinggi);

void main() {
  var durasiFilm = Durasi.dariMenit(145);
  durasiFilm.info();


  const resolusi1 = ResolusiLayar(1920, 1080);
  const resolusi2 = ResolusiLayar(1920, 1080);

  bool apakahIdentik = identical(resolusi1, resolusi2);
  print('Identik: $apakahIdentik');
}