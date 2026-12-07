Future<bool> cekLogin(String username, String password) async {
  await Future.delayed(Duration(milliseconds: 200));
  return username == 'mery' && password == 'rahasia';
}

Future<void> main() async {
  print('Login mery...');
  bool hasilMery = await cekLogin('mery', 'rahasia');
  print(hasilMery ? 'Berhasil' : 'Gagal');

  print('Login tata...');
  bool hasilTata = await cekLogin('tata', '123');
  print(hasilTata ? 'Berhasil' : 'Gagal');
}