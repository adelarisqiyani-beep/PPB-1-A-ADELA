Stream<int> antrian() async* {
  for (int i = 1; i <= 10; i++) {
    await Future.delayed(Duration(milliseconds: 50));
    yield i;
  }
}

Future<void> main() async {
  int jumlahDilayani = 0;

  await for (var nomor in antrian()) {
    print('Melayani antrian $nomor');
    jumlahDilayani++;

    if (nomor == 3) {
      print('Loket tutup');
      break;
    }
  }

  print('Total dilayani: $jumlahDilayani');
}