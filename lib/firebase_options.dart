
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCA_LDeKbtfafaYibMBm7yeXoqkzKwhTZU',
    appId: '1:586571107233:web:1be77a74fa7d56fc1ed9e0',
    messagingSenderId: '586571107233',
    projectId: 'kisanmitra-k6x4q',
    authDomain: 'kisanmitra-k6x4q.firebaseapp.com',
    storageBucket: 'kisanmitra-k6x4q.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCA_LDeKbtfafaYibMBm7yeXoqkzKwhTZU',
    appId: '1:162484553733:android:e465355491179652a7b8a7',
    messagingSenderId: '586571107233',
    projectId: 'kisanmitra-k6x4q',
    storageBucket: 'kisanmitra-k6x4q.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCA_LDeKbtfafaYibMBm7yeXoqkzKwhTZU',
    appId: '1:162484553733:ios:a7957416711818a7a7b8a7',
    messagingSenderId: '586571107233',
    projectId: 'kisanmitra-k6x4q',
    storageBucket: 'kisanmitra-k6x4q.firebasestorage.app',
    iosBundleId: 'com.example.kisanmitra',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCA_LDeKbtfafaYibMBm7yeXoqkzKwhTZU',
    appId: '1:162484553733:ios:a7957416711818a7a7b8a7',
    messagingSenderId: '586571107233',
    projectId: 'kisanmitra-k6x4q',
    storageBucket: 'kisanmitra-k6x4q.firebasestorage.app',
    iosBundleId: 'com.example.kisanmitra',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCA_LDeKbtfafaYibMBm7yeXoqkzKwhTZU',
    appId: '1:162484553733:web:e52c9a997329dceaa7b8a7',
    messagingSenderId: '586571107233',
    projectId: 'kisanmitra-k6x4q',
    authDomain: 'kisanmitra-k6x4q.firebaseapp.com',
    storageBucket: 'kisanmitra-k6x4q.firebasestorage.app',
  );
}
