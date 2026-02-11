import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseStorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String> uploadProfileImage({
    required File image,
    required String uid,
  }) async {
    final ref = _storage.ref().child('profile_images/$uid.jpg');

    await ref.putFile(image);

    return await ref.getDownloadURL();
  }
}
