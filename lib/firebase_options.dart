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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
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
    apiKey: 'AIzaSyDQXObLR93TrRhJQrp1FzuSrJWSfcmbUr8',
    appId: '1:871494033703:web:f92abfcb5b65e6d545c902',
    messagingSenderId: '871494033703',
    projectId: 'sportlocate-228',
    authDomain: 'sportlocate-228.firebaseapp.com',
    storageBucket: 'sportlocate-228.firebasestorage.app',
    measurementId: 'G-LMLPW08Z74',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB1xEIEPFDNBDN6gHkGnkuFOQZLNYkB4ls',
    appId: '1:871494033703:android:22212ab99333ce7a45c902',
    messagingSenderId: '871494033703',
    projectId: 'sportlocate-228',
    storageBucket: 'sportlocate-228.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBgiXIi7szFX09E72knGNHqugRXnjMF9g4',
    appId: '1:871494033703:ios:353da2ded172330b45c902',
    messagingSenderId: '871494033703',
    projectId: 'sportlocate-228',
    storageBucket: 'sportlocate-228.firebasestorage.app',
    iosBundleId: 'tg.SportLocate.sportlocate',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDQXObLR93TrRhJQrp1FzuSrJWSfcmbUr8',
    appId: '1:871494033703:web:7136ae3a15e3971c45c902',
    messagingSenderId: '871494033703',
    projectId: 'sportlocate-228',
    authDomain: 'sportlocate-228.firebaseapp.com',
    storageBucket: 'sportlocate-228.firebasestorage.app',
    measurementId: 'G-95BNN3W39Y',
  );
}
