import 'package:Notlarim/models/users_model.dart';
import 'package:Notlarim/services/note_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final CollectionReference usersCollection = FirebaseFirestore.instance
      .collection('kullanicilar');

  final NoteServicee noteServicee = NoteServicee();

  /// Kullanıcı ekleme (kayit)
  Future<String?> addUser(Users user) async {
    try {
      // Kullanıcı adı çakışması kontrolü
      final query =
          await usersCollection
              .where('kullaniciAdi', isEqualTo: user.name)
              .limit(1)
              .get();

      if (query.docs.isNotEmpty) {
        return 'Bu kullanıcı adı zaten alınmış.';
      }

      // Firebase Authentication'da oluştur
      final UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: user.email,
            password: user.sifre,
          );

      // Firestore'a ekle (şifre yok)
      await usersCollection.doc(userCredential.user!.uid).set(user.toMap());

      return null; // Başarılı
    } on FirebaseAuthException catch (e) {
      return "Kayıt hatası: ${e.message}";
    } catch (e) {
      return "Bilinmeyen hata: $e";
    }
  }

  /// Kullanıcı giriş (giris)
  Future<String?> loginUser(String name, String sifre, bool rememberMe) async {
    try {
      // Kullanıcı adından email bul
      final query =
          await usersCollection
              .where('kullaniciAdi', isEqualTo: name)
              .limit(1)
              .get();

      if (query.docs.isEmpty) {
        return "Kullanıcı bulunamadı.";
      }

      final data = query.docs.first.data() as Map<String, dynamic>;
      final email = data['email'];
      if (email == null || email.isEmpty) {
        return "Kullanıcı e-posta bilgisi bulunamadı.";
      }

      // FirebaseAuth ile giriş yap
      await _auth.signInWithEmailAndPassword(email: email, password: sifre);
      // Beni hatırla seçiliyse email ve password kaydet
      final prefs = await SharedPreferences.getInstance();
      if (rememberMe) {
        await prefs.setString('username', name);
        await prefs.setString('password', sifre);
      } else {
        await prefs.remove('username');
        await prefs.remove('password');
      }
      return null; // Başarılı
    } on FirebaseAuthException catch (e) {
      return "Giriş hatası: ${e.message}";
    } catch (e) {
      return "Bilinmeyen hata: $e";
    }
  }

  /// Kullanıcı silme (hem Firestore hem Auth)
  Future<String?> deleteUser(String userId) async {
    try {
      await noteServicee.deleteAllNotes();
      // Firestore'dan sil
      await usersCollection.doc(userId).delete();

      // Eğer giriş yapmış kullanıcı siliniyorsa, Auth'tan da sil
      final currentUser = _auth.currentUser;
      if (currentUser != null && currentUser.uid == userId) {
        await currentUser.delete();
      }

      return null; // Başarılı
    } on FirebaseAuthException catch (e) {
      return "Silme hatası: ${e.message}";
    } catch (e) {
      return "Bilinmeyen hata: $e";
    }
  }

  /// Tüm kullanıcılar (real-time stream)
  Stream<List<Users>> getUsers() {
    return usersCollection.snapshots().map(
      (snapshot) =>
          snapshot.docs
              .map(
                (doc) =>
                    Users.fromMap(doc.data() as Map<String, dynamic>, doc.id),
              )
              .toList(),
    );
  }
}
