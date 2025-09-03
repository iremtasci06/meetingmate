class Users {
  final String email;
  final String name;
  final String sifre;

  Users({required this.email, required this.name, required this.sifre});

  // Firebase'den gelen veriyi User objesine çevir
  factory Users.fromMap(Map<String, dynamic> data, String documentId) {
    return Users(
      email: data['email'],
      name: data['kullaniciAdi'],
      sifre: data['sifre'],
    );
  }
  // Firebase'e kaydetmek için Map formatına çevir
  Map<String, dynamic> toMap() {
    return {'email': email, 'kullaniciAdi': name};
  }
}
