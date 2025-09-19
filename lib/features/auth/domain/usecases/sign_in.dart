import 'package:firebase_auth/firebase_auth.dart';
import 'package:kisanmitra/features/auth/domain/repositories/auth_repository.dart';

class SignIn {
  final AuthRepository repository;

  SignIn(this.repository);

  Future<UserCredential> call(String email, String password) {
    return repository.signInWithEmailAndPassword(email, password);
  }
}
