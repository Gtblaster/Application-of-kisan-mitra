import 'package:firebase_auth/firebase_auth.dart';
import 'package:kisanmitra/features/auth/domain/repositories/auth_repository.dart';

class GetUser {
  final AuthRepository repository;

  GetUser(this.repository);

  Future<User?> call() {
    return repository.currentUser;
  }
}
