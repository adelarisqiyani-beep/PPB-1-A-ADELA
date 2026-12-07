enum Semester { ganjil, genap, pendek }

void main() {
  for (var semester in Semester.values) {
    print('${semester.index}: ${semester.name}');
  }

  var sekarang = Semester.ganjil;
  print(sekarang == Semester.ganjil);
}