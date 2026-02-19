import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/practice_model.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String> uploadAudio(File file) async {
    try {
      String fileName =
          "audio_${DateTime.now().millisecondsSinceEpoch}.mp3";

      final ref = _storage.ref().child('practice_audio/$fileName');

      final uploadTask = ref.putFile(file);

      final snapshot = await uploadTask;

      final downloadUrl = await snapshot.ref.getDownloadURL();

      return downloadUrl;
    } catch (e) {
      throw Exception("Upload failed: $e");
    }
  }

  Future<void> savePractice(PracticeModel model) async {
    await _firestore.collection('practices').add(model.toJson());
  }

  Stream<List<PracticeModel>> getPractices() {
    return _firestore
        .collection('practices')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => PracticeModel.fromJson(doc.data(), doc.id))
        .toList());
  }
}
