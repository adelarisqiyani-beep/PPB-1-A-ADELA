class User {
  // 1. Property
  String username;
  String email;
  String role;
  bool isActive;

  // 2. Constructor Utama dengan Named Parameter & Default Value
  User({
    required this.username,
    required this.email,
    this.role = 'member',
    this.isActive = true,
  });

  // 3. Named Constructor untuk Admin
  User.admin(this.username, this.email)
      : role = 'admin',
        isActive = true;

  // 4. Named Constructor untuk Guest
  User.guest()
      : username = 'guest',
        email = '-',
        role = 'viewer',
        isActive = true;

  // 5. Method untuk menampilkan profil sesuai format output
  void tampilkanProfil() {
    print('$username | $email | $role | aktif: $isActive');
  }
}

void main() {
  var member = User(username: 'budi', email: 'budi@mail.com');
  var admin  = User.admin('siti','siti@kantor.com');
  var guest  = User.guest();

  member.tampilkanProfil();
  admin.tampilkanProfil();
  guest.tampilkanProfil();
}