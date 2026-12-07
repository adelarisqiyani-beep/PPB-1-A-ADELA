Future<bool> autentikasi(String user, String pass) async {
  await Future.delayed(Duration(milliseconds: 150));
  return user == 'admin' && pass == 'polita123';
}

Future<Map<String, dynamic>> ambilProfil(String user) async {
  await Future.delayed(Duration(milliseconds: 100));
  return {
    'user': user,
    'nama': 'Administrator Utama',
    'role': 'Super Admin',
  };
}

Future<void> prosesLogin(String user, String pass) async {
  print('Memproses login untuk $user...');

  bool isSukses = await autentikasi(user, pass);

  if (isSukses) {
    var profil = await ambilProfil(user);
    print('Login Berhasil! Selamat datang, ${profil['nama']} (${profil['role']}).');
  } else {
    print('Login Gagal: Kredensial tidak valid!');
  }
}

void main() async {
  await prosesLogin('admin', 'polita123');

  print('---');

  await prosesLogin('Merihh', 'salah123');
}
