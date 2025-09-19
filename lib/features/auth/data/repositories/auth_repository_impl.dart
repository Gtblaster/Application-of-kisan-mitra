import 'package:firebase_auth/firebase_auth.dart';
import 'package:kisanmitra/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:kisanmitra/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Stream<User?> get authStateChanges => FirebaseAuth.instance.authStateChanges();

  @override
  Future<User?> get currentUser async => FirebaseAuth.instance.currentUser;

  @override
  Future<UserCredential> signInWithEmailAndPassword(String email, String password) {
    return remoteDataSource.signInWithEmailAndPassword(email, password);
  }

  @override
  Future<UserCredential> signInWithGoogle() {
    return remoteDataSource.signInWithGoogle();
  }

  @override
  Future<void> signOut() {
    return remoteDataSource.signOut();
  }
}
