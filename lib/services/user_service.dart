
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meetingmate/models/users_model.dart';


class UserService{
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final CollectionReference usersCollection =
      FirebaseFirestore.instance.collection('kullanicilar');

  Future<String?> addUser(Users user) async {
    try {
      final query = await usersCollection
          .where('kullaniciAdi', isEqualTo: user.name)
          .limit(1)
          .get();

      if (query.docs.isNotEmpty) {
        return 'Bu kullanıcı adı zaten alınmış.';
      }

      final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: user.email,
        password: user.sifre,
      );
      await usersCollection.doc(userCredential.user!.uid).set(user.toMap());

      return null; // Başarılı
    } catch (e) {
      return e.toString();
    }  // Hata varsa mesaj döndür
  }

  Future<void> deleteUser(String userId) async{
    await usersCollection.doc(userId).delete();
  }

  Future<String?> loginUser(String name,String sifre) async{
    try {
    final query = await usersCollection.where('kullaniciAdi', isEqualTo: name).limit(1).get();

    if (query.docs.isEmpty) {
      return "Kullanıcı bulunamadı.";
    }

    final email = query.docs.first['email'];

    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: sifre,
    );

    return null; // Giriş başarılı
  } on FirebaseAuthException catch (e) {
        return "Giriş hatası: ${e.message}";
    } catch (e) {
        return "Bilinmeyen hata: $e";
    }
}

  Stream<List<Users>> getUsers() {
    return usersCollection.snapshots().map((snapshot) =>
        snapshot.docs
            .map((doc) => Users.fromMap(doc.data() as Map<String, dynamic>, doc.id))
            .toList());
  }

}