import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String?> registerUser({
    required String email,
    required String sifre,
    required String kullaniciAdi,
  }) async {
    try {
      // Kullanıcı adı daha önce alınmış mı kontrol et
      final query = await _firestore
          .collection('kullanicilar')
          .where('kullaniciAdi', isEqualTo: kullaniciAdi)
          .limit(1)
          .get();

      if (query.docs.isNotEmpty) {
        return "Bu kullanıcı adı zaten alınmış.";
      }

      // Yeni kullanıcı oluştur
      final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: sifre,
      );

      // Firestore'a kullanıcı bilgilerini kaydet
      await _firestore.collection('kullanicilar').doc(userCredential.user!.uid).set({
        'email': email,
        'kullaniciAdi': kullaniciAdi,
        'uid': userCredential.user!.uid,
        'kayitTarihi': DateTime.now().toIso8601String(),
      });

      return null; // başarıyla tamamlandı
    } on FirebaseAuthException catch (e) {
      return "FirebaseAuth Hatası: ${e.message}";
    } on FirebaseException catch (e) {
      return "Firebase Hatası: ${e.message}";
    } catch (e) {
      return "Bilinmeyen hata: $e";
    }
  }

  Future<String?> loginWithUsername({
    required String kullaniciAdi,
    required String sifre,
  }) async {
    try {
      // Kullanıcı adından email adresini bul
      final query = await _firestore
          .collection('kullanicilar')
          .where('kullaniciAdi', isEqualTo: kullaniciAdi)
          .limit(1)
          .get();

      if (query.docs.isEmpty) {
        return "Kullanıcı bulunamadı.";
      }

      final email = query.docs.first['email'];

      // Giriş yap
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: sifre,
      );

      return null; // başarıyla giriş yapıldı
    } on FirebaseAuthException catch (e) {
      return "Giriş hatası: ${e.message}";
    } catch (e) {
      return "Bilinmeyen giriş hatası: $e";
    }
  }
}